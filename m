From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.xml2rfc: migrate override wrapper to by-name
Date: Fri, 18 Dec 2026 16:09:45 +0000
Message-ID: <604272.patch.c8f31c0190c4@nixpkgs.nixlore.dev>
In-Reply-To: <604272@nixpkgs.nixlore.dev>
References: <604272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604272/commits/c8f31c0190c4bea558d70915cea118a08baa6812
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xml2rfc/package.nix | 5 +++++
 pkgs/top-level/all-packages.nix     | 2 --
 2 files changed, 5 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/xm/xml2rfc/package.nix

diff --git a/pkgs/by-name/xm/xml2rfc/package.nix b/pkgs/by-name/xm/xml2rfc/package.nix
new file mode 100644
index 000000000000..0b9210a9415a
--- /dev/null
+++ b/pkgs/by-name/xm/xml2rfc/package.nix
@@ -0,0 +1,5 @@
+{
+  python3Packages,
+}:
+
+python3Packages.toPythonApplication python3Packages.xml2rfc
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 399c3cb87b32..e8f8b8e0f14c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9753,8 +9753,6 @@ with pkgs;
 
   diceware = with python3Packages; toPythonApplication diceware;
 
-  xml2rfc = with python3Packages; toPythonApplication xml2rfc;
-
   ape = callPackage ../applications/misc/ape { };
   apeClex = callPackage ../applications/misc/ape/apeclex.nix { };
 
