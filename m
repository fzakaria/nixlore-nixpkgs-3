From: "romildo" <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] rage: set HOME for compilation with efl-1.19.0
Date: Fri, 21 Apr 2017 17:54:09 +0000
Message-ID: <25095.patch.8bccaeeef9ee@nixpkgs.nixlore.dev>
In-Reply-To: <25095@nixpkgs.nixlore.dev>
References: <25095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25095/commits/8bccaeeef9ee66abc590bf8848a0577ce60897d7
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/enlightenment/rage.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/desktops/enlightenment/rage.nix b/pkgs/desktops/enlightenment/rage.nix
index a92221050580..da95a0d8b3d0 100644
--- a/pkgs/desktops/enlightenment/rage.nix
+++ b/pkgs/desktops/enlightenment/rage.nix
@@ -38,6 +38,10 @@ stdenv.mkDerivation rec {
     "-I${efl}/include/ethumb-client-1"
   ];
 
+  preConfigure = ''
+    export HOME="$TEMPDIR"
+  '';
+
   meta = {
     description = "Video + Audio player along the lines of mplayer";
     homepage = http://enlightenment.org/;
