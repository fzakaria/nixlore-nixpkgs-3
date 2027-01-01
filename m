From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pinboard: migrate wrapper to by-name
Date: Fri, 01 Jan 2027 16:17:05 +0000
Message-ID: <610208.patch.c153af965a7e@nixpkgs.nixlore.dev>
In-Reply-To: <610208@nixpkgs.nixlore.dev>
References: <610208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610208/commits/c153af965a7e782dd898f632963dc9fd08d23f13
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pinboard/package.nix | 5 +++++
 pkgs/top-level/all-packages.nix      | 2 --
 2 files changed, 5 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/pi/pinboard/package.nix

diff --git a/pkgs/by-name/pi/pinboard/package.nix b/pkgs/by-name/pi/pinboard/package.nix
new file mode 100644
index 000000000000..d921c90af006
--- /dev/null
+++ b/pkgs/by-name/pi/pinboard/package.nix
@@ -0,0 +1,5 @@
+{
+  python3Packages,
+}:
+
+python3Packages.toPythonApplication python3Packages.pinboard
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fb49bc955cd5..d88135a1bb31 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7857,8 +7857,6 @@ with pkgs;
     ocamlPackages = ocaml-ng.ocamlPackages_4_14;
   };
 
-  pinboard = with python3Packages; toPythonApplication pinboard;
-
   pinboard-notes-backup = haskell.lib.compose.justStaticExecutables haskellPackages.pinboard-notes-backup;
 
   inherit (callPackage ../applications/virtualization/singularity/packages.nix { })
