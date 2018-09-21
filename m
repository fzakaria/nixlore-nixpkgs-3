From: "Niklas Thorne" <notrupertthorne@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] patchShebang needed for sandboxed build
Date: Fri, 21 Sep 2018 12:46:01 +0000
Message-ID: <47117.patch.1dd16eff350c@nixpkgs.nixlore.dev>
In-Reply-To: <47117@nixpkgs.nixlore.dev>
References: <47117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47117/commits/1dd16eff350cbcab64bbfe6585f2b57a6606242a
X-GitHub-Login: nthorne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/uftrace/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/uftrace/default.nix b/pkgs/development/tools/uftrace/default.nix
index 3aa0ab3e9f12..fa57ce9df21f 100644
--- a/pkgs/development/tools/uftrace/default.nix
+++ b/pkgs/development/tools/uftrace/default.nix
@@ -11,6 +11,10 @@ stdenv.mkDerivation rec {
     sha256 = "0rn2xwd87qy5ihn5zq9pwq8cs1vfmcqqz0wl70wskkgp2ccsd9x8";
   };
 
+  postUnpack = ''
+        patchShebangs .
+  '';
+
   meta = {
     description = "Function (graph) tracer for user-space";
     homepage = https://github.com/namhyung/uftrace;
