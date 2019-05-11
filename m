From: "Bas van Dijk" <v.dijk.bas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] elasticsearchPlugins.elasticsearch_analysis_lemmagen: add alias
Date: Sat, 11 May 2019 19:03:19 +0000
Message-ID: <61315.patch.07f649b8fe48@nixpkgs.nixlore.dev>
In-Reply-To: <61315@nixpkgs.nixlore.dev>
References: <61315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61315/commits/07f649b8fe48391b9fb161a1685842f8a93d9537
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For 19.03 backwards compatibility.
---
 pkgs/servers/search/elasticsearch/plugins.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/search/elasticsearch/plugins.nix b/pkgs/servers/search/elasticsearch/plugins.nix
index f45b948a6f7f..b87fbcba9fdc 100644
--- a/pkgs/servers/search/elasticsearch/plugins.nix
+++ b/pkgs/servers/search/elasticsearch/plugins.nix
@@ -25,7 +25,10 @@ let
         maintainers = (a.meta.maintainers or []) ++ (with stdenv.lib.maintainers; [ offline ]);
       };
     });
-in {
+in rec {
+
+  # The following alias is for backwards compatibility with 19.03.
+  elasticsearch_analysis_lemmagen = analysis-lemmagen;
 
   analysis-lemmagen = esPlugin rec {
     name = "elasticsearch-analysis-lemmagen-${version}";
