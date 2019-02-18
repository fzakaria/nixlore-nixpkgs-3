From: "Michael Eden" <themichaeleden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bind mount host's devfs so we can talk to devices
Date: Mon, 18 Feb 2019 01:31:33 +0000
Message-ID: <55973.patch.6221036f13d4@nixpkgs.nixlore.dev>
In-Reply-To: <55973@nixpkgs.nixlore.dev>
References: <55973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55973/commits/6221036f13d431a7e15d657ed4b743c967250795
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/build-fhs-userenv/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/build-fhs-userenv/default.nix b/pkgs/build-support/build-fhs-userenv/default.nix
index 2d464e6b5220..2846722f252e 100644
--- a/pkgs/build-support/build-fhs-userenv/default.nix
+++ b/pkgs/build-support/build-fhs-userenv/default.nix
@@ -88,7 +88,7 @@ let
     done
 
     exec ${bubblewrap}/bin/bwrap \
-      --dev /dev \
+      --dev-bind /dev /dev \
       --proc /proc \
       --chdir "$(pwd)" \
       --unshare-all \
