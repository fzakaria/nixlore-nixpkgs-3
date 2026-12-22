From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fishMinimal: drop in favour of `fish.minimal`
Date: Tue, 22 Dec 2026 06:28:01 +0000
Message-ID: <605871.patch.debdc3100b8d@nixpkgs.nixlore.dev>
In-Reply-To: <605871@nixpkgs.nixlore.dev>
References: <605871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605871/commits/debdc3100b8d35523e2b914156df396348034012
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222062801.47tU32h-OHuUNG9fjyQrg795VYc-yP9J16aQG0HqTLE@z>

---
 pkgs/by-name/fi/fish/package.nix        | 3 +++
 pkgs/by-name/fi/fishMinimal/package.nix | 8 --------
 pkgs/top-level/aliases.nix              | 1 +
 3 files changed, 4 insertions(+), 8 deletions(-)
 delete mode 100644 pkgs/by-name/fi/fishMinimal/package.nix

diff --git a/pkgs/by-name/fi/fish/package.nix b/pkgs/by-name/fi/fish/package.nix
index eeb4f27c7b59..f17f8ad8192a 100644
--- a/pkgs/by-name/fi/fish/package.nix
+++ b/pkgs/by-name/fi/fish/package.nix
@@ -403,6 +403,9 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   passthru = {
+    minimal = fish.override {
+      usePython = false;
+    };
     shellPath = "/bin/fish";
     tests = {
       nixos = lib.optionalAttrs stdenv.hostPlatform.isLinux nixosTests.fish;
diff --git a/pkgs/by-name/fi/fishMinimal/package.nix b/pkgs/by-name/fi/fishMinimal/package.nix
deleted file mode 100644
index 065d60d2e612..000000000000
--- a/pkgs/by-name/fi/fishMinimal/package.nix
+++ /dev/null
@@ -1,8 +0,0 @@
-# nixpkgs-update: no auto update
-{
-  fish,
-}:
-
-fish.override {
-  usePython = false;
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index cf3299c6cfef..1559ae902fbe 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -955,6 +955,7 @@ mapAliases {
   firefox-wayland = throw "'firefox-wayland' has been renamed to/replaced by 'firefox'"; # Converted to throw 2025-10-27
   firmwareLinuxNonfree = throw "'firmwareLinuxNonfree' has been renamed to/replaced by 'linux-firmware'"; # Converted to throw 2025-10-27
   fishfight = throw "'fishfight' has been renamed to/replaced by 'jumpy'"; # Converted to throw 2025-10-27
+  fishMinimal = throw "'fishMinimal' has been renamed to/replaced by 'fish.minimal'"; # Converted to throw 2026-12-22
   fishy = throw "'fishy' has been removed because it was unmaintained upstream"; # Added 2026-08-18
   fit-trackee = throw "'fit-trackee' has been renamed to/replaced by 'fittrackee'"; # Converted to throw 2025-10-27
   fixup_yarn_lock = throw "`fixup_yarn_lock` has been removed, please use `fixup-yarn-lock` instead."; # Added 2026-04-25
