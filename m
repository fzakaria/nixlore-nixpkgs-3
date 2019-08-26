From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] botan2: 2.7 -> 2.11
Date: Mon, 26 Aug 2019 07:32:05 +0000
Message-ID: <67480.patch.f4374883fcaf@nixpkgs.nixlore.dev>
In-Reply-To: <67480@nixpkgs.nixlore.dev>
References: <67480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67480/commits/f4374883fcaf75611de4f0f8a26a9360fdd02542
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/botan/2.0.nix     | 4 ++--
 pkgs/development/libraries/botan/generic.nix | 1 +
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/botan/2.0.nix b/pkgs/development/libraries/botan/2.0.nix
index 91f7f6647304..0c6e77cc3377 100644
--- a/pkgs/development/libraries/botan/2.0.nix
+++ b/pkgs/development/libraries/botan/2.0.nix
@@ -1,9 +1,9 @@
 { callPackage, ... } @ args:
 
 callPackage ./generic.nix (args // {
-  baseVersion = "2.7";
+  baseVersion = "2.11";
   revision = "0";
-  sha256 = "142aqabwc266jxn8wrp0f1ffrmcvdxwvyh8frb38hx9iaqazjbg4";
+  sha256 = "0bwndamxfn34f7igkpmc8zs7xf52qwsjbykjm53583wxnff9cyra";
   postPatch = ''
     sed -e 's@lang_flags "@&--std=c++11 @' -i src/build-data/cc/{gcc,clang}.txt
   '';
diff --git a/pkgs/development/libraries/botan/generic.nix b/pkgs/development/libraries/botan/generic.nix
index 18b1b47f6d38..8eaaa259f79e 100644
--- a/pkgs/development/libraries/botan/generic.nix
+++ b/pkgs/development/libraries/botan/generic.nix
@@ -16,6 +16,7 @@ stdenv.mkDerivation rec {
     urls = [
        "http://files.randombit.net/botan/v${baseVersion}/Botan-${version}.tgz"
        "http://botan.randombit.net/releases/Botan-${version}.tgz"
+       "https://github.com/randombit/botan/archive/${version}.tar.gz"
     ];
     inherit sha256;
   };
