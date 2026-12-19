From: "royce-c" <114127058+royce-c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/frigate: add trailing slash to /live/jsmpeg location
Date: Sat, 19 Dec 2026 00:26:50 +0000
Message-ID: <604460.patch.29df0b9fdb4a@nixpkgs.nixlore.dev>
In-Reply-To: <604460@nixpkgs.nixlore.dev>
References: <604460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604460/commits/29df0b9fdb4a566afd343b57f15c8f09f6117c32
X-GitHub-Login: royce-c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/video/frigate.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
index 236bb31b842f..36f793cbdb4a 100644
--- a/nixos/modules/services/video/frigate.nix
+++ b/nixos/modules/services/video/frigate.nix
@@ -477,7 +477,7 @@ in
                 proxy_set_header Connection $frigate_forward_connection;
               '';
           };
-          "/live/jsmpeg" = {
+          "/live/jsmpeg/" = {
             proxyPass = "http://frigate-jsmpeg/";
             recommendedProxySettings = true;
             extraConfig =
