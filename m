From: "Maksymilian Owsianny" <Maksymilian.Owsianny@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fixed idris wrapper to make idris work with different backends.
Date: Sun, 28 Sep 2014 22:59:23 +0000
Message-ID: <4314.patch.51bd54612055@nixpkgs.nixlore.dev>
In-Reply-To: <4314@nixpkgs.nixlore.dev>
References: <4314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4314/commits/51bd54612055f36681d0dac5e23fb0746d574ed6
X-GitHub-Login: MaxOw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/idris/wrapper.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/idris/wrapper.nix b/pkgs/development/compilers/idris/wrapper.nix
index fce5c0c89f37..2985b33c1706 100644
--- a/pkgs/development/compilers/idris/wrapper.nix
+++ b/pkgs/development/compilers/idris/wrapper.nix
@@ -6,5 +6,6 @@ runCommand "idris-wrapper" {} ''
   ln -s ${idris_plain}/bin/idris $out/bin
       wrapProgram $out/bin/idris \
         --suffix NIX_CFLAGS_COMPILE : '"-I${gmp}/include -L${gmp}/lib -L${boehmgc}/lib"' \
-        --suffix PATH : ${gcc}/bin
+        --suffix PATH : ${gcc}/bin \
+        --suffix PATH : ${idris_plain}/bin
 ''
