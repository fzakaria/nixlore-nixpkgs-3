From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] luaPackages.luv: Remove # TODO for darwin linking
Date: Wed, 19 Feb 2020 12:01:49 +0000
Message-ID: <80528.patch.139c3cdf820c@nixpkgs.nixlore.dev>
In-Reply-To: <80528@nixpkgs.nixlore.dev>
References: <80528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80528/commits/139c3cdf820c06057fabb75a8c6c640d1dee082e
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/overrides.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index c0e3ead6a59c..6750ad15bcc0 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -309,7 +309,6 @@ with super;
     ]
     ;
     # Fixup linking libluv.dylib, for some reason it's not linked against lua correctly.
-    # TODO: Check if that's needed on darwin
     NIX_LDFLAGS = pkgs.lib.optionalString pkgs.stdenv.isDarwin
       (if isLuaJIT then "-lluajit-${lua.luaversion}" else "-llua");
     propagatedBuildInputs = [ lua ];
