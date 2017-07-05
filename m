From: "roblabla" <robinlambertz+dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] gitlab: Fix packaging, compile gettext files before assets
Date: Wed, 05 Jul 2017 22:06:12 +0000
Message-ID: <27159.patch.259970d26e14@nixpkgs.nixlore.dev>
In-Reply-To: <27159@nixpkgs.nixlore.dev>
References: <27159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27159/commits/259970d26e14e81a571823215fe2822bc56ff3b5
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/gitlab/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/gitlab/default.nix b/pkgs/applications/version-management/gitlab/default.nix
index 26017297e078..e41f542ad106 100644
--- a/pkgs/applications/version-management/gitlab/default.nix
+++ b/pkgs/applications/version-management/gitlab/default.nix
@@ -138,10 +138,10 @@ stdenv.mkDerivation rec {
     # Compile assets. We skip the yarn check because it fails
     export GITLAB_DATABASE_ADAPTER=nulldb
     export SKIP_STORAGE_VALIDATION=true
+    rake gettext:compile RAILS_ENV=production
     rake rake:assets:precompile RAILS_ENV=production NODE_ENV=production
     rake webpack:compile RAILS_ENV=production NODE_ENV=production
     rake gitlab:assets:fix_urls RAILS_ENV=production NODE_ENV=production
-    rake gettext:compile RAILS_ENV=production
 
     mv config/gitlab.yml config/gitlab.yml.example
     rm config/secrets.yml
