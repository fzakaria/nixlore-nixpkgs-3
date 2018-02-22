From: "Michael Fellinger" <michael.fellinger@xing.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Use fetchFromGitHub instead of fetchTarball
Date: Thu, 22 Feb 2018 13:04:19 +0000
Message-ID: <35334.patch.78cc9cb4c647@nixpkgs.nixlore.dev>
In-Reply-To: <35334@nixpkgs.nixlore.dev>
References: <35334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35334/commits/78cc9cb4c64704b60d42fcfeadad60a3d0c345aa
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/patchwork/default.nix     | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/patchwork/default.nix b/pkgs/applications/networking/instant-messengers/patchwork/default.nix
index fb81ab1849c2..fd4f806e674c 100644
--- a/pkgs/applications/networking/instant-messengers/patchwork/default.nix
+++ b/pkgs/applications/networking/instant-messengers/patchwork/default.nix
@@ -8,8 +8,10 @@ let
 
   nodejs = nodejs-8_x;
 
-  yarn2nix = (import (fetchTarball {
-    url = https://github.com/moretea/yarn2nix/archive/d6e05a521bd92b2647bb7e853363d234f21b2cfd.tar.gz;
+  yarn2nix = (import (fetchFromGitHub {
+    owner = "moretea";
+    repo = "yarn2nix";
+    rev = "d6e05a521bd92b2647bb7e853363d234f21b2cfd";
     sha256 = "1nvpii9p41vrb6zvr8rqcvmycrl6lnzzaif85qj1aavizncgb4wy";
   }) {
     inherit nodejs;
