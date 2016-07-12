From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why can't Linux be built remotely?
Date: Tue, 12 Jul 2016 16:53:30 +0000
Message-ID: <16263.c232107838@nixpkgs.nixlore.dev>
In-Reply-To: <16263@nixpkgs.nixlore.dev>
References: <16263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16263#issuecomment-232107838
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into this issue while using `nixops` to deploy a custom kernel to a virtual machine.  Here is the minimal reproducing `nixops` config that caused the problem:

``` nix
{ local = { config, pkgs, ... }: {
    config.deployment.targetEnv = "virtualbox";
    config.deployment.virtualbox.memorySize = 4096;
    config.deployment.virtualbox.headless   = true;
    config.boot.kernelPackages = pkgs.linuxPackages_4_4;
    config.nixpkgs.config.packageOverrides = pkgs:
    {
        stdenv = pkgs.stdenv // {
            platform = pkgs.stdenv.platform // {
                kernelExtraConfig = "CMA y" ;
           };
        };
    };
  };
}
```

Here's the rough chain of events:
- The host machine that you deploy from is OS X and the VM is Linux so `nixops` is smart and tries to build the Linux config and the Linux kernel on the VM using `nix`'s support for remote builds
- The build for the Linux config on the VM succeeds
- However, the VM does not support the `big-parallel` system feature required by the Linux kernel derivation so the VM refuses to build the Linux kernel
- `nixops` then falls back to trying to build the Linux kernel locally on the host (OS X), failing with the exact same error described at the beginning of this issue

```
error: a ‘x86_64-linux’ is required to build ‘/nix/store/...-linux-4.4.12.drv’, but I am a ‘x86_64-darwin’
```

I was able to work around this by:
- Forking `pkgs/os-specific/linux/kernel/manual-config.nix` to `./manual-config-fork.nix` and deleting the `requiredSystemFeatures = [ "big-parallel" ];` line in my fork

``` diff
diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/tmp/test/manual-config.nix
index 8da8f20..1cc8f7f 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/tmp/test/manual-config.nix
@@ -194,8 +194,6 @@ let
           $installFlags "''${installFlagsArray[@]}"
       '');

-      requiredSystemFeatures = [ "big-parallel" ];
-
       meta = {
         description =
           "The Linux kernel" +
```
- Adding the following `buildLinux` override to my original `nixops` config

``` diff
diff --git a/vbox.nix b/vbox2.nix
index 1e209c5..1d34157 100644
--- a/vbox.nix
+++ b/vbox2.nix
@@ -5,6 +5,8 @@
     config.boot.kernelPackages = pkgs.linuxPackages_4_4;
     config.nixpkgs.config.packageOverrides = pkgs:
     {
+        buildLinux = pkgs.callPackage ./manual-config-fork.nix {};
+
         stdenv = pkgs.stdenv // {
             platform = pkgs.stdenv.platform // {
                 kernelExtraConfig = "CMA y" ;
```

With those two changes the Linux kernel now successfully builds on the VM instead of OS X.

Would it be possible for `nix` output improved diagnostics about why it's not selecting remote build machines?  If people are okay with that proposal I might have time to contribute a pull request
