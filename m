From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/45] notifymuch: migrate to pyproject
Date: Sat, 08 Aug 2026 19:58:18 +0000
Message-ID: <550583.patch.7545387fe105@nixpkgs.nixlore.dev>
In-Reply-To: <550583@nixpkgs.nixlore.dev>
References: <550583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550583/commits/7545387fe105227a0b53b03d63d9dbd47d4dfa00
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/notifymuch/package.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/no/notifymuch/package.nix b/pkgs/by-name/no/notifymuch/package.nix
index ee9b6d6176e0..83bad5c6a084 100644
--- a/pkgs/by-name/no/notifymuch/package.nix
+++ b/pkgs/by-name/no/notifymuch/package.nix
@@ -5,30 +5,33 @@
   libnotify,
   wrapGAppsHook3,
   gtk3,
-  python3,
+  python3Packages,
 }:
 
-python3.pkgs.buildPythonApplication {
+python3Packages.buildPythonApplication {
   pname = "notifymuch";
   version = "0.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kspi";
     repo = "notifymuch";
     # https://github.com/kspi/notifymuch/issues/11
     rev = "9d4aaf54599282ce80643b38195ff501120807f0";
-    sha256 = "1lssr7iv43mp5v6nzrfbqlfzx8jcc7m636wlfyhhnd8ydd39n6k4";
+    hash = "sha256-ZBqbRmseNQuhd5SbYephTKL+HcXL5W/NLrcOsuPJWtM=";
   };
 
+  build-system = with python3Packages; [ setuptools ];
+
   propagatedBuildInputs = [
     libnotify
     gtk3
-  ]
-  ++ (with python3.pkgs; [
+  ];
+
+  dependencies = with python3Packages; [
     notmuch
     pygobject3
-  ]);
+  ];
 
   nativeBuildInputs = [
     gobject-introspection
