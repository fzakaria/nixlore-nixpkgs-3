From: "Matt McHenry" <github@matt.mchenryfamily.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openjdk: 11.0.1 -> 11.0.2
Date: Sat, 16 Feb 2019 15:06:02 +0000
Message-ID: <55903.patch.b8a6937506ea@nixpkgs.nixlore.dev>
In-Reply-To: <55903@nixpkgs.nixlore.dev>
References: <55903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55903/commits/b8a6937506eaba3feddf96f08ca48d7c3829a036
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/openjdk/11.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/compilers/openjdk/11.nix b/pkgs/development/compilers/openjdk/11.nix
index a389f0f5ca1a..e89d4237f645 100644
--- a/pkgs/development/compilers/openjdk/11.nix
+++ b/pkgs/development/compilers/openjdk/11.nix
@@ -18,16 +18,15 @@ let
     else "amd64";
 
   major = "11";
-  update = ".0.1";
-  build = "13";
-  repover = "jdk-${major}${update}+${build}";
+  update = ".0.2";
+  repover = "jdk-${major}${update}-ga";
 
   openjdk = stdenv.mkDerivation {
-    name = "openjdk-${major}${update}-b${build}";
+    name = "openjdk-${major}${update}-ga";
 
     src = fetchurl {
       url = "http://hg.openjdk.java.net/jdk-updates/jdk${major}u/archive/${repover}.tar.gz";
-      sha256 = "1ri3fv67rvs9xxhc3ynklbprhxbdsgpwafbw6wqj950xy5crgysm";
+      sha256 = "0xcb0i6j3qrihmq4klx2lkwhd6xmk4xxcvk1dkc5z15vvh937l8b";
     };
 
     nativeBuildInputs = [ pkgconfig ];
@@ -53,9 +52,6 @@ let
 
       configureFlagsArray=(
         "--with-boot-jdk=${bootjdk.home}"
-        "--with-update-version=${major}${update}"
-        "--with-build-number=${build}"
-        "--with-milestone=fcs"
         "--enable-unlimited-crypto"
         "--disable-debug-symbols"
         "--with-zlib=system"
