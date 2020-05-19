From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libarchive: fix build
Date: Tue, 19 May 2020 01:22:28 +0000
Message-ID: <88111.patch.fbe521afdd4a@nixpkgs.nixlore.dev>
In-Reply-To: <88111@nixpkgs.nixlore.dev>
References: <88111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88111/commits/fbe521afdd4a9ce341a0651d719823e4ea0bd720
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libarchive/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/libarchive/default.nix b/pkgs/development/libraries/libarchive/default.nix
index 0f6b196d1507..f78f56bbb757 100644
--- a/pkgs/development/libraries/libarchive/default.nix
+++ b/pkgs/development/libraries/libarchive/default.nix
@@ -1,5 +1,5 @@
 {
-  fetchFromGitHub, stdenv, pkgconfig, autoreconfHook,
+  fetchurl, stdenv, pkgconfig,
   acl, attr, bzip2, e2fsprogs, libxml2, lzo, openssl, sharutils, xz, zlib,
 
   # Optional but increases closure only negligibly.
@@ -12,16 +12,14 @@ stdenv.mkDerivation rec {
   pname = "libarchive";
   version = "3.4.2";
 
-  src = fetchFromGitHub {
-    owner = "libarchive";
-    repo = "libarchive";
-    rev = "v${version}";
-    sha256 = "0mjm77wbqs8sbn9j44lj39nwbg6anmgz6pkyfxsww54a4rs0p3iz";
+  src = fetchurl {
+    url = "https://github.com/libarchive/libarchive/releases/download/v${version}/libarchive-${version}.tar.gz";
+    sha256 = "0xk12znlmbywxi3nnx15asiki5vb5k46scfpzblg3v1j4v8mh3dn";
   };
 
   outputs = [ "out" "lib" "dev" ];
 
-  nativeBuildInputs = [ pkgconfig autoreconfHook ];
+  nativeBuildInputs = [ pkgconfig ];
   buildInputs = [ sharutils zlib bzip2 openssl xz lzo ]
     ++ stdenv.lib.optionals stdenv.isLinux [ e2fsprogs attr acl ]
     ++ stdenv.lib.optional xarSupport libxml2;
