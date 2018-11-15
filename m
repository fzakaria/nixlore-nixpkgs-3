From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos tests: test the nixpkgs prefix instead
Date: Thu, 15 Nov 2018 20:19:14 +0000
Message-ID: <50427.patch.3ccf102de1c4@nixpkgs.nixlore.dev>
In-Reply-To: <50427@nixpkgs.nixlore.dev>
References: <50427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50427/commits/3ccf102de1c4c76b2e43252388a4fbfa34fe2c86
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/boot.nix                  | 2 +-
 nixos/tests/containers-imperative.nix | 2 +-
 nixos/tests/installer.nix             | 4 ++--
 3 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/boot.nix b/nixos/tests/boot.nix
index c9bb1e77c6d0..8ff69c0fc280 100644
--- a/nixos/tests/boot.nix
+++ b/nixos/tests/boot.nix
@@ -31,7 +31,7 @@ let
 
           # Test whether the channel got installed correctly.
           $machine->succeed("nix-instantiate --dry-run '<nixpkgs>' -A hello");
-          $machine->succeed("nix-env --dry-run -iA nixos.procps");
+          $machine->succeed("nix-env --dry-run -iA nixpkgs.procps");
 
           $machine->shutdown;
         '';
diff --git a/nixos/tests/containers-imperative.nix b/nixos/tests/containers-imperative.nix
index 782095a09dad..b9f0fb2133b5 100644
--- a/nixos/tests/containers-imperative.nix
+++ b/nixos/tests/containers-imperative.nix
@@ -38,7 +38,7 @@ import ./make-test.nix ({ pkgs, ...} : {
   testScript =
     ''
       # Make sure we have a NixOS tree (required by ‘nixos-container create’).
-      $machine->succeed("PAGER=cat nix-env -qa -A nixos.hello >&2");
+      $machine->succeed("PAGER=cat nix-env -qa -A nixpkgs.hello >&2");
 
       # Create some containers imperatively.
       my $id1 = $machine->succeed("nixos-container create foo --ensure-unique-name");
diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index e03fc459cb87..823a7490a276 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -147,12 +147,12 @@ let
       $machine->succeed("nix-store --verify --check-contents >&2");
 
       # Check whether the channel works.
-      $machine->succeed("nix-env -iA nixos.procps >&2");
+      $machine->succeed("nix-env -iA nixpkgs.procps >&2");
       $machine->succeed("type -tP ps | tee /dev/stderr") =~ /.nix-profile/
           or die "nix-env failed";
 
       # Check that the daemon works, and that non-root users can run builds (this will build a new profile generation through the daemon)
-      $machine->succeed("su alice -l -c 'nix-env -iA nixos.procps' >&2");
+      $machine->succeed("su alice -l -c 'nix-env -iA nixpkgs.procps' >&2");
 
       # We need a writable Nix store on next boot.
       $machine->copyFileFromHost(
