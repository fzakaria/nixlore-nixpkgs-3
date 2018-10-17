From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Kernel: support shellHook when defining kernel
Date: Wed, 17 Oct 2018 11:03:15 +0000
Message-ID: <48616.patch.57915b00b221@nixpkgs.nixlore.dev>
In-Reply-To: <48616@nixpkgs.nixlore.dev>
References: <48616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48616/commits/57915b00b22155e300b5bb12b5bf14143253a9ef
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So that
```
  pkg = linuxManualConfig {
    inherit stdenv;
    inherit (linux_mptcp_94) src version modDirVersion;

    # we need this to true else the kernel can't parse the config and
    # detect if modules are in used
    allowImportFromDerivation = true;

    shellHook = ''
      touch .scmversion
      echo "hello boss"
    '';
  };
```
works for instance.
---
 pkgs/os-specific/linux/kernel/manual-config.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index 5e6023582082..f5c8ba31d903 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -36,6 +36,8 @@ in {
   allowImportFromDerivation ? false,
   # ignored
   features ? null,
+
+  shellHook ? ""
 }:
 
 let
@@ -269,6 +271,8 @@ stdenv.mkDerivation ((drvAttrs config stdenv.hostPlatform.platform kernelPatches
 
   hardeningDisable = [ "bindnow" "format" "fortify" "stackprotector" "pic" ];
 
+  inherit shellHook;
+
   # Absolute paths for compilers avoid any PATH-clobbering issues.
   makeFlags = commonMakeFlags ++ [
     "CC=${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc"
