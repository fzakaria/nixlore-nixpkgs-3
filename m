From: "Gabriel Gonzalez" <gabriel@awakenetworks.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Set `config` explicitly to `{}`
Date: Sat, 14 Oct 2017 03:23:44 +0000
Message-ID: <30399.patch.d997aad66da4@nixpkgs.nixlore.dev>
In-Reply-To: <30399@nixpkgs.nixlore.dev>
References: <30399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30399/commits/d997aad66da45d5f6c1977847c42fb5cca03a21c
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... as suggested by @taktoa

This prevents the derivation from accidentally picking up impure `config`
sources like `~/.config/nixpkgs/config.nix` or `$NIXPKGS_CONFIG`
---
 doc/bootstrap.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/bootstrap.xml b/doc/bootstrap.xml
index f3aa32532a9a..733e7d192483 100644
--- a/doc/bootstrap.xml
+++ b/doc/bootstrap.xml
@@ -79,7 +79,7 @@ with rec {
     tarball = stage1-tarball;
   };
 
-  stage1 = import stage1-path { inherit system; };
+  stage1 = import stage1-path { inherit system; config = {}; };
 };
 
 let
