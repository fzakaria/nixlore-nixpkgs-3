From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/gerrit: improve settings type description
Date: Sun, 24 May 2020 22:36:31 +0000
Message-ID: <88828.patch.b9640e7d408f@nixpkgs.nixlore.dev>
In-Reply-To: <88828@nixpkgs.nixlore.dev>
References: <88828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88828/commits/b9640e7d408f7c7d11a2822606545d7e07ca6d38
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/gerrit.nix | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/gerrit.nix b/nixos/modules/services/web-apps/gerrit.nix
index 657b1a4fc5ba..2907de9ca7bb 100644
--- a/nixos/modules/services/web-apps/gerrit.nix
+++ b/nixos/modules/services/web-apps/gerrit.nix
@@ -7,11 +7,24 @@ let
   # NixOS option type for git-like configs
   gitIniType = with types;
     let
-      primitiveType = either str (either bool int);
-      multipleType = either primitiveType (listOf primitiveType);
+      primitiveType = oneOf [ str bool int ] //
+        { description = "primitive type: string, boolean or integer";
+          precedence = 1;
+        };
+      multipleType = either primitiveType (listOf primitiveType) //
+        { description = "one or a list of primitive values";
+          precedence = 1;
+        };
       sectionType = lazyAttrsOf multipleType;
       supersectionType = lazyAttrsOf (either multipleType sectionType);
-    in lazyAttrsOf supersectionType;
+    in lazyAttrsOf supersectionType //
+      { description = ''
+          Git configuration: a (lazy) attribute set of either top-level
+          settings or nested attribute sets (sections) of settings.
+          Each setting can be ${multipleType.description}, meaning
+          strings, booleans or integer numbers.
+        '';
+      };
 
   gerritConfig = pkgs.writeText "gerrit.conf" (
     lib.generators.toGitINI cfg.settings
