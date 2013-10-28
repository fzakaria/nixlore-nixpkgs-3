From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/graphite: limit amount of log message defaults
Date: Mon, 28 Oct 2013 14:11:41 +0000
Message-ID: <1135.patch.c1ad1892953e@nixpkgs.nixlore.dev>
In-Reply-To: <1135@nixpkgs.nixlore.dev>
References: <1135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1135/commits/c1ad1892953e81df17abfeebc90572878d31d2b9
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/graphite.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/monitoring/graphite.nix b/nixos/modules/services/monitoring/graphite.nix
index a4928963f70c..dc4261bdb097 100644
--- a/nixos/modules/services/monitoring/graphite.nix
+++ b/nixos/modules/services/monitoring/graphite.nix
@@ -52,6 +52,9 @@ in {
           PICKLE_RECEIVER_INTERFACE = 127.0.0.1
           LINE_RECEIVER_INTERFACE = 127.0.0.1
           CACHE_QUERY_INTERFACE = 127.0.0.1
+          # Do not log every update
+          LOG_UPDATES = False
+          LOG_CACHE_HITS = False
         '';
         type = types.uniq types.string;
       };
