From: =?utf-8?q?Maximilian_G=C3=BCntner?= <code@klandest.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gem-config: add postgresql buildInput for sequel_pg
Date: Wed, 07 Dec 2016 19:08:15 +0000
Message-ID: <20981.patch.37db22947427@nixpkgs.nixlore.dev>
In-Reply-To: <20981@nixpkgs.nixlore.dev>
References: <20981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20981/commits/37db229474270cb1d17e063c17d4ae622e15ed19
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Maximilian Güntner <code@klandest.in>
---
 pkgs/development/ruby-modules/gem-config/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index 26925de8db42..b889ae60d639 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -164,6 +164,10 @@ in
       '';
     } else {};
 
+  sequel_pg = attrs: {
+    buildInputs = [ postgresql ];
+  };
+
   snappy = attrs: {
     buildInputs = [ args.snappy ];
   };
