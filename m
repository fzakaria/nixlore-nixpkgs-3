From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pinboard-notes-backup: migrate wrapper to by-name
Date: Fri, 01 Jan 2027 16:17:06 +0000
Message-ID: <610208.patch.6c5aea157bc9@nixpkgs.nixlore.dev>
In-Reply-To: <610208@nixpkgs.nixlore.dev>
References: <610208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610208/commits/6c5aea157bc9a505b692b4866a0388a7a7c28974
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pinboard-notes-backup/package.nix | 6 ++++++
 pkgs/top-level/all-packages.nix                   | 2 --
 2 files changed, 6 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/pi/pinboard-notes-backup/package.nix

diff --git a/pkgs/by-name/pi/pinboard-notes-backup/package.nix b/pkgs/by-name/pi/pinboard-notes-backup/package.nix
new file mode 100644
index 000000000000..8ab5078f249d
--- /dev/null
+++ b/pkgs/by-name/pi/pinboard-notes-backup/package.nix
@@ -0,0 +1,6 @@
+{
+  haskell,
+  haskellPackages,
+}:
+
+haskell.lib.compose.justStaticExecutables haskellPackages.pinboard-notes-backup
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d88135a1bb31..b389b4275114 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7857,8 +7857,6 @@ with pkgs;
     ocamlPackages = ocaml-ng.ocamlPackages_4_14;
   };
 
-  pinboard-notes-backup = haskell.lib.compose.justStaticExecutables haskellPackages.pinboard-notes-backup;
-
   inherit (callPackage ../applications/virtualization/singularity/packages.nix { })
     apptainer
     singularity
