From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] entr: 4.2 -> 4.3, pname
Date: Mon, 07 Oct 2019 23:36:50 +0000
Message-ID: <70682.patch.a94fe42644c3@nixpkgs.nixlore.dev>
In-Reply-To: <70682@nixpkgs.nixlore.dev>
References: <70682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70682/commits/a94fe42644c3d1ff6df2caf84cca9e32396caea3
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/entr/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/entr/default.nix b/pkgs/tools/misc/entr/default.nix
index 7233236216fe..2c93c3054b11 100644
--- a/pkgs/tools/misc/entr/default.nix
+++ b/pkgs/tools/misc/entr/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
   dontAddPrefix = true;
   doCheck = true;
   checkTarget = "test";
-  installFlags = [ "PREFIX=$(out)" ];
+  installFlags = [ "PREFIX=${placeholder "out"}" ];
 
   meta = with stdenv.lib; {
     homepage = http://entrproject.org/;
