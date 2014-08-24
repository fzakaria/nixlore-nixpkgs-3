From: "Rok Garbas" <rok@garbas.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] correctly link to theme
Date: Sun, 24 Aug 2014 23:39:52 +0000
Message-ID: <3774.patch.f85e228306c9@nixpkgs.nixlore.dev>
In-Reply-To: <3774@nixpkgs.nixlore.dev>
References: <3774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3774/commits/f85e228306c9b4a8de788afb478bf220b74e6e55
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/redmine.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/redmine.nix b/nixos/modules/services/misc/redmine.nix
index 5e036dcee5b6..9750c07e83bd 100644
--- a/nixos/modules/services/misc/redmine.nix
+++ b/nixos/modules/services/misc/redmine.nix
@@ -52,7 +52,7 @@ let
       ln -s ${cfg.stateDir}/db/schema.rb db/schema.rb
 
       for theme in ${concatStringsSep " " (mapAttrsToList unpack cfg.themes)}; do
-        ln -s $theme public/themes/''${theme##*-redmine-theme-}
+        ln -s $theme/* public/themes/
       done
 
       cat > config/database.yml <<EOF
