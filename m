From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/19] nixos/nginx: allow 'proxy_buffering off' in gixy checks
Date: Tue, 16 Dec 2025 21:41:51 +0000
Message-ID: <471466.patch.d58165a14867@nixpkgs.nixlore.dev>
In-Reply-To: <471466@nixpkgs.nixlore.dev>
References: <471466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471466/commits/d58165a14867f86c7e516a940badd67e16da6286
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/nginx/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index adfed0faa42e..f5f2500ee662 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -1453,6 +1453,8 @@ in
             "default_server_flag"
             # open_file_cache vs stat syscalls
             "try_files_is_evil_too"
+            # not proxy buffering is sensible for some services
+            "proxy_buffering_off"
           ];
           example = [ "version_disclosure" ];
           description = ''
