From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/opengl: enable S3TC by default
Date: Sun, 15 Mar 2020 04:01:15 +0000
Message-ID: <82630.patch.e874eaba76ef@nixpkgs.nixlore.dev>
In-Reply-To: <82630@nixpkgs.nixlore.dev>
References: <82630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82630/commits/e874eaba76efd3516b1fe89ec3c2533842219492
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patents expired in 2017:

* https://www.phoronix.com/scan.php?page=news_item&px=S3TC-Patent-Expires-Next-Week

* https://www.phoronix.com/scan.php?page=news_item&px=S3TC-For-Mesa-Finally

Resolves #82627.
---
 nixos/modules/hardware/opengl.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/hardware/opengl.nix b/nixos/modules/hardware/opengl.nix
index 28cddea8b79c..fc2e52c67db1 100644
--- a/nixos/modules/hardware/opengl.nix
+++ b/nixos/modules/hardware/opengl.nix
@@ -76,12 +76,13 @@ in
 
       s3tcSupport = mkOption {
         type = types.bool;
-        default = false;
+        default = true;
         description = ''
           Make S3TC(S3 Texture Compression) via libtxc_dxtn available
-          to OpenGL drivers instead of the patent-free S2TC replacement.
+          to OpenGL drivers.
 
-          Using this library may require a patent license depending on your location.
+          Using this library may previously have required a patent
+          license depending on your location, but they expired in 2017.
         '';
       };
 
