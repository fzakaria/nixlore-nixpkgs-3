From: "Tom Ient" <tom@ient.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Apply suggestions from code review
Date: Sun, 29 Sep 2019 18:52:38 +0000
Message-ID: <70030.patch.a6820ca6d74c@nixpkgs.nixlore.dev>
In-Reply-To: <70030@nixpkgs.nixlore.dev>
References: <70030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70030/commits/a6820ca6d74c8199d43ef8d090db2bd367d39540
X-GitHub-Login: Abbie5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gtk3-nocsd/default.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/gtk3-nocsd/default.nix b/pkgs/development/libraries/gtk3-nocsd/default.nix
index 6ca8a317e210..388c8dcce805 100644
--- a/pkgs/development/libraries/gtk3-nocsd/default.nix
+++ b/pkgs/development/libraries/gtk3-nocsd/default.nix
@@ -11,18 +11,23 @@ stdenv.mkDerivation rec {
 
   src = fetchFromGitHub {
     owner = "ZaWertun";
-    repo = "${pname}";
+    repo = pname;
     rev = "v${version}";
     sha256 = "035rrn9jq9bdfkmmj6xl4q8paqx7xf3hxsw6gslgk86sh7x56lvi";
   };
 
-  nativeBuildInputs = [
-    pkgconfig
+  buildInputs = [
     gtk3
     gobject-introspection
   ];
 
-  makeFlags = [ "prefix=$(out)" ];
+  nativeBuildInputs = [
+    pkgconfig
+  ];
+
+  makeFlags = [
+    "prefix=${placeholder "out"}"
+  ];
 
   meta = with stdenv.lib; {
     description = "A hack to disable gtk+ 3 client side decoration";
