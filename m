From: "Kevin van Zonneveld" <vanzonneveld@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Run riak with its `dataDir` as `HOME` so Erlang cookie can be written
Date: Thu, 22 Sep 2016 20:52:40 +0000
Message-ID: <18853.patch.6d3b06ce37d1@nixpkgs.nixlore.dev>
In-Reply-To: <18853@nixpkgs.nixlore.dev>
References: <18853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18853/commits/6d3b06ce37d178b50432f527d5b1583fec887399
X-GitHub-Login: kvz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/18852
---
 nixos/modules/services/databases/riak.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/databases/riak.nix b/nixos/modules/services/databases/riak.nix
index bee768fa42ae..a7c53f32c8d0 100644
--- a/nixos/modules/services/databases/riak.nix
+++ b/nixos/modules/services/databases/riak.nix
@@ -108,6 +108,7 @@ in
         pkgs.bash
       ];
 
+      environment.HOME = "${cfg.dataDir}";
       environment.RIAK_DATA_DIR = "${cfg.dataDir}";
       environment.RIAK_LOG_DIR = "${cfg.logDir}";
       environment.RIAK_ETC_DIR = "/etc/riak";
