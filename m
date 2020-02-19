From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] luaPackages.compat53: copy c-api/ needed for luv build
Date: Wed, 19 Feb 2020 12:01:48 +0000
Message-ID: <80528.patch.a60662ef6264@nixpkgs.nixlore.dev>
In-Reply-To: <80528@nixpkgs.nixlore.dev>
References: <80528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80528/commits/a60662ef62644cec2a50460ad730e2f08de4f6ef
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/overrides.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index b33977c85b93..c0e3ead6a59c 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -264,6 +264,13 @@ with super;
     disabled = luaOlder "5.1" || (luaAtLeast "5.4");
   });
 
+  compat53 = super.compat53.override (old: {
+    # needed for luv build
+    postInstall = ''
+      cp -r c-api $out/c-api
+    '';
+  });
+
   luv = pkgs.stdenv.mkDerivation rec {
 
     pname = super.luv.pname;
