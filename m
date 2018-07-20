From: "Alexey Lebedeff" <binarin@binarin.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gitlab: Increase systemd timeout for tests
Date: Fri, 20 Jul 2018 11:09:07 +0000
Message-ID: <43844.patch.c8721b4c4142@nixpkgs.nixlore.dev>
In-Reply-To: <43844@nixpkgs.nixlore.dev>
References: <43844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43844/commits/c8721b4c4142c784deff904f5c3126c338337314
X-GitHub-Login: binarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because it takes at least 10 minutes even on a good bare-metal server.
---
 nixos/tests/gitlab.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/gitlab.nix b/nixos/tests/gitlab.nix
index e26488629ab9..1d5e6d46171d 100644
--- a/nixos/tests/gitlab.nix
+++ b/nixos/tests/gitlab.nix
@@ -19,7 +19,7 @@ import ./make-test.nix ({ pkgs, ...} : {
         };
       };
 
-      systemd.services.gitlab.serviceConfig.TimeoutStartSec = "10min";
+      systemd.services.gitlab.serviceConfig.TimeoutStartSec = "30min";
       services.gitlab = {
         enable = true;
         databasePassword = "dbPassword";
