From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] folly: disable on 32bit (unsupported)
Date: Sat, 10 Jan 2015 15:13:59 +0000
Message-ID: <5690.patch.d58fd144accf@nixpkgs.nixlore.dev>
In-Reply-To: <5690@nixpkgs.nixlore.dev>
References: <5690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5690/commits/d58fd144accf4d8a8016ffb9091fdc55d8056e33
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 776d7962219f81e566b7822f6133479bca979b8e)
Signed-off-by: Domen Kožar <domen@dev.si>
---
 pkgs/development/libraries/folly/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/folly/default.nix b/pkgs/development/libraries/folly/default.nix
index 27c7b6738050..66d4f73096b8 100644
--- a/pkgs/development/libraries/folly/default.nix
+++ b/pkgs/development/libraries/folly/default.nix
@@ -29,7 +29,8 @@ stdenv.mkDerivation rec {
     description = "A YAML parser and emitter for C++";
     homepage = https://code.google.com/p/yaml-cpp/;
     license = licenses.mit;
-    platforms = platforms.unix;
+    # 32bit is not supported: https://github.com/facebook/folly/issues/103
+    platforms = [ "x86_64-linux" ];
     maintainers = maintainers.abbradar;
   };
 }
