From: "Nicolas B. Pierron" <nicolas.b.pierron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/31] Firefox Sync Server: Fix copy&paste issue.
Date: Thu, 11 Dec 2014 23:07:02 +0000
Message-ID: <5301.patch.a0154145d52c@nixpkgs.nixlore.dev>
In-Reply-To: <5301@nixpkgs.nixlore.dev>
References: <5301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5301/commits/a0154145d52c27416c65d7c2289f3fae61182181
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/firefox/sync-server.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/services/networking/firefox/sync-server.nix b/nixos/modules/services/networking/firefox/sync-server.nix
index db249fe5a72f..0d2306c69949 100644
--- a/nixos/modules/services/networking/firefox/sync-server.nix
+++ b/nixos/modules/services/networking/firefox/sync-server.nix
@@ -127,8 +127,6 @@ in
         fi
       '';
       serviceConfig.ExecStart = "paster serve ${syncServerIni}";
-      serviceConfig.User = "deluge";
-      serviceConfig.Group = "deluge";
     };
 
   };
