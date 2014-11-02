From: "Tom Hunger" <tehunger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] The norokiri setup changed (how did this ever work?) - fix it.
Date: Sun, 02 Nov 2014 23:33:42 +0000
Message-ID: <4796.patch.c08f99d5550a@nixpkgs.nixlore.dev>
In-Reply-To: <4796@nixpkgs.nixlore.dev>
References: <4796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4796/commits/c08f99d5550aa6eede22bd37de77d7038df5ecce
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/gitlab/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/gitlab/default.nix b/pkgs/applications/version-management/gitlab/default.nix
index a48328760930..66e69821893c 100644
--- a/pkgs/applications/version-management/gitlab/default.nix
+++ b/pkgs/applications/version-management/gitlab/default.nix
@@ -55,7 +55,7 @@ in stdenv.mkDerivation rec {
       --use-system-libraries \
       --with-xslt-dir=${libxslt} \
       --with-xml2-dir=${libxml2} \
-      --with-pkg-config \
+      --with-pkg-config=${pkgconfig}/bin/pkg-config \
       --with-pg-config=${postgresql}/bin/pg_config
 
     # See https://github.com/gitlabhq/gitlab-public-wiki/wiki/Trouble-Shooting-Guide:
