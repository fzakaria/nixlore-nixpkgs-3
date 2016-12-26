From: =?utf-8?q?Maximilian_G=C3=BCntner?= <code@klandest.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hydra: remove any patches from aws-sdk-cpp
Date: Mon, 26 Dec 2016 01:09:24 +0000
Message-ID: <21418.patch.9830852d3227@nixpkgs.nixlore.dev>
In-Reply-To: <21418@nixpkgs.nixlore.dev>
References: <21418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21418/commits/9830852d322734f57d073e0f23ef6b936884349f
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

215b1e519b added a patch to aws-sdk-cpp which does not
apply to the override in hydra's aws-sdk-cpp, since it
is an older version fetched from edolstra/aws-sdk-cpp
which does not contain `aws-cpp-sdk-s3-encryption/CMakeLists.txt`

Signed-off-by: Maximilian Güntner <code@klandest.in>
---
 pkgs/development/tools/misc/hydra/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/misc/hydra/default.nix b/pkgs/development/tools/misc/hydra/default.nix
index e3d2c4950bcd..620b36450d6c 100644
--- a/pkgs/development/tools/misc/hydra/default.nix
+++ b/pkgs/development/tools/misc/hydra/default.nix
@@ -92,6 +92,7 @@ in releaseTools.nixBuild rec {
           rev = "local";
           sha256 = "1vhgsxkhpai9a7dk38q4r239l6dsz2jvl8hii24c194lsga3g84h";
         };
+        patches = [];
       }))
     ];
 
