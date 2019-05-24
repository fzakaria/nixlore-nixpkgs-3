From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/install-grub: include child configs in grub menu
Date: Fri, 24 May 2019 22:26:00 +0000
Message-ID: <45345.rc287530341@nixpkgs.nixlore.dev>
In-Reply-To: <45345.rc259316392@nixpkgs.nixlore.dev>
References: <45345@nixpkgs.nixlore.dev> <45345.rc259316392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45345#discussion_r287530341
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -185,6 +194,43 @@ let
>        ${preBootCommands}
>        $machine->waitForUnit("network.target");
>        $machine->shutdown;
> +
> +      # Tests for validating clone configuration entries in grub menu
> +      if ($testCloneConfig) {

This:

```diff
diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 173f9ccbcad..4619f73a044 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -86,14 +86,6 @@ let
     in if !isEfi && !(pkgs.stdenv.isi686 || pkgs.stdenv.isx86_64) then
       throw "Non-EFI boot methods are only supported on i686 / x86_64"
     else ''
-      my $testCloneConfig = 0;
-
-      ${if testCloneConfig == true then
-          ''$testCloneConfig = 1;''
-          else
-          '' ''
-      }
-
       $machine->start;
 
       # Make sure that we get a login prompt etc.
@@ -196,7 +188,7 @@ let
       $machine->shutdown;
 
       # Tests for validating clone configuration entries in grub menu
-      if ($testCloneConfig) {
+      if (${toString testCloneConfig}) {
         # Reboot Machine
         $machine = createMachine({ ${hdFlags} qemuFlags => "${qemuFlags}", name => "clone-default-config" });
         ${preBootCommands}
```
