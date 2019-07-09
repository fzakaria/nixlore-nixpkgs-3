From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/install-grub: include child configs in grub menu
Date: Tue, 09 Jul 2019 22:55:02 +0000
Message-ID: <45345.c509839819@nixpkgs.nixlore.dev>
In-Reply-To: <45345@nixpkgs.nixlore.dev>
References: <45345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45345#issuecomment-509839819
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Making the whole block of code conditional in nix, instead of in perl, fixes the issue. (Though, reformat the added block accordingly too.)

```diff
diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 3218475c38a..93479134712 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -188,8 +188,8 @@ let
       $machine->waitForUnit("network.target");
       $machine->shutdown;

+      ${optionalString testCloneConfig ''
       # Tests for validating clone configuration entries in grub menu
-      if (${toString testCloneConfig}) {
         # Reboot Machine
         $machine = createMachine({ ${hdFlags} qemuFlags => "${qemuFlags}", name => "clone-default-config" });
         ${preBootCommands}
@@ -222,7 +222,7 @@ let
         $machine->succeed("test -e /etc/gitconfig");

         $machine->shutdown;
-      }
+      ''}

     '';

```

(And to test, just in case, `nix-build nixos/release.nix -A tests.installer.simpleUefiGrubClone.x86_64-linux` and `nix-build nixos/release.nix -A tests.installer.simpleUefiGrub.x86_64-linux`)
