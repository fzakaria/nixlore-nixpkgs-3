From: "John Wiegley" <johnw@newartisans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/95] swig: ccache tests broken on Darwin with Gcc 4.8.3
Date: Thu, 26 Jun 2014 01:44:45 +0000
Message-ID: <3085.patch.6ab3e693a3fa@nixpkgs.nixlore.dev>
In-Reply-To: <3085@nixpkgs.nixlore.dev>
References: <3085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3085/commits/6ab3e693a3faa14e3cbd94478d0cd63fae852756
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/swig/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/misc/swig/default.nix b/pkgs/development/tools/misc/swig/default.nix
index 80c6b20e69d0..09978b5ad650 100644
--- a/pkgs/development/tools/misc/swig/default.nix
+++ b/pkgs/development/tools/misc/swig/default.nix
@@ -12,6 +12,8 @@ stdenv.mkDerivation rec {
   # 'make check' uses boost and tcl
   buildInputs = stdenv.lib.optionals doCheck [ boost tcl ];
 
+  configureFlags = stdenv.lib.optionalString stdenv.isDarwin "--disable-ccache";
+
   meta = {
     description = "SWIG, an interface compiler that connects C/C++ code to higher-level languages";
 
