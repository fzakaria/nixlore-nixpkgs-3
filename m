From: "Dries Van Daele" <dries_van_daele@telenet.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add tabling to yap
Date: Sat, 05 Oct 2013 19:03:38 +0000
Message-ID: <1046.patch.89964dd24188@nixpkgs.nixlore.dev>
In-Reply-To: <1046@nixpkgs.nixlore.dev>
References: <1046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1046/commits/89964dd2418854b9465043484b8d6e1b477a2b1e
X-GitHub-Login: DriesVanDaele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/yap/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/yap/default.nix b/pkgs/development/compilers/yap/default.nix
index 44e407105690..a29c0de65b87 100644
--- a/pkgs/development/compilers/yap/default.nix
+++ b/pkgs/development/compilers/yap/default.nix
@@ -11,6 +11,8 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ readline gmp zlib ];
 
+  configureFlags = "--enable-tabling=yes";
+
   meta = {
     homepage = "http://www.dcc.fc.up.pt/~vsc/Yap/";
     description = "Yap Prolog System is a ISO-compatible high-performance Prolog compiler";
