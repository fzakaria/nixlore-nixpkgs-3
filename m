From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/graylog: use `types.lines` for extraConfig
Date: Sat, 06 Jul 2019 18:12:11 +0000
Message-ID: <64390.patch.98eccabb9dc1@nixpkgs.nixlore.dev>
In-Reply-To: <64390@nixpkgs.nixlore.dev>
References: <64390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64390/commits/98eccabb9dc14a8e10ec0717d4a6af5f74f0ef4f
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `types.lines` type makes it possible to define `extraConfig` in
multiple files and simply concat the contents.
---
 nixos/modules/services/logging/graylog.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/logging/graylog.nix b/nixos/modules/services/logging/graylog.nix
index ee5668254981..c8c4a9ff06db 100644
--- a/nixos/modules/services/logging/graylog.nix
+++ b/nixos/modules/services/logging/graylog.nix
@@ -108,7 +108,7 @@ in
       };
 
       extraConfig = mkOption {
-        type = types.str;
+        type = types.lines;
         default = "";
         description = "Any other configuration options you might want to add";
       };
