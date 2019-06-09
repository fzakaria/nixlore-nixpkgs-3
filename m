From: "Symphorien Gibol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] os-prober.tests: make the test stricter
Date: Sun, 09 Jun 2019 18:30:28 +0000
Message-ID: <62904.patch.4cab05598c73@nixpkgs.nixlore.dev>
In-Reply-To: <62904@nixpkgs.nixlore.dev>
References: <62904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62904/commits/4cab05598c731b718513ae4e0a73026c42063e8a
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

os-prober should be able to probe unmounted filesystems
---
 nixos/tests/os-prober.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/nixos/tests/os-prober.nix b/nixos/tests/os-prober.nix
index a386a5d43bc6..9cd9f4ecd150 100644
--- a/nixos/tests/os-prober.nix
+++ b/nixos/tests/os-prober.nix
@@ -46,10 +46,6 @@ let
       # vda is a filesystem without partition table
       forceInstall = true;
     };
-    fileSystems."/mnt" = {
-      device = "/dev/vdb1";
-      options = [ "ro" ];
-    };
     nix.binaryCaches = lib.mkForce [ ];
     nix.extraOptions = ''
       hashed-mirrors =
