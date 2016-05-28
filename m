From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] fava: 0.3.0 -> 1.0
Date: Sat, 28 May 2016 16:36:34 +0000
Message-ID: <15785.patch.a5f2daf3004a@nixpkgs.nixlore.dev>
In-Reply-To: <15785@nixpkgs.nixlore.dev>
References: <15785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15785/commits/a5f2daf3004a07b568fa7d490a248f5eb2e7a6ff
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also updates the fava-only dependency of beancount: 2.0b11 -> 2.0b12

Beancount itself does not have releases, they are just published as such
on pypi, therefor we have a special package for fava here.
---
 pkgs/applications/office/fava/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/office/fava/default.nix b/pkgs/applications/office/fava/default.nix
index 5cbd7af472d9..7665d6fa824b 100644
--- a/pkgs/applications/office/fava/default.nix
+++ b/pkgs/applications/office/fava/default.nix
@@ -7,12 +7,12 @@ let
   # master branch of the beancount repository (as the maintainer does not
   # release versions).
   beancount = python3Packages.buildPythonPackage rec {
-    version = "2.0b11";
+    version = "2.0b12";
     name = "beancount-${version}";
 
     src = pkgs.fetchurl {
       url = "mirror://pypi/b/beancount/${name}.tar.gz";
-      sha256 = "0x7mflb6s1s0jd3pbcyf9rk19fj78spwpyb8ha7nslklfizml7qh";
+      sha256 = "0n0wyi2yhmf8l46l5z68psk4rrzqkgqaqn93l0wnxsmp1nmqly9z";
     };
 
     buildInputs = with python3Packages; [ nose ];
@@ -49,12 +49,12 @@ let
 
 in
 python3Packages.buildPythonApplication rec {
-  version = "0.3.0";
+  version = "1.0";
   name = "fava-${version}";
 
   src = fetchurl {
     url = "https://github.com/aumayr/fava/releases/download/v${version}/beancount-fava-${version}.tar.gz";
-    sha256 = "1a5ws0amy2wf9vh4rxk9vn8822zfyizfprhrlnndwfps6mxd63np";
+    sha256 = "1yks1vy4cskv1h4dib0zx2cl8xz4kz4qx9n8v76w3di21w2gmak3";
   };
 
   buildInputs = with python3Packages; [ pytest ];
