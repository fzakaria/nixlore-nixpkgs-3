From: "ash lea" <ashlea@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] elasticsearchPlugins.search-guard: fix homepage link
Date: Sun, 10 Nov 2019 05:36:16 +0000
Message-ID: <73150.patch.f92cc632aee3@nixpkgs.nixlore.dev>
In-Reply-To: <73150@nixpkgs.nixlore.dev>
References: <73150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73150/commits/f92cc632aee36fe1a9ae3ae17ed176cc79c4a931
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/search/elasticsearch/plugins.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/search/elasticsearch/plugins.nix b/pkgs/servers/search/elasticsearch/plugins.nix
index 7615acf3f8e7..a40a142368ab 100644
--- a/pkgs/servers/search/elasticsearch/plugins.nix
+++ b/pkgs/servers/search/elasticsearch/plugins.nix
@@ -116,6 +116,7 @@ in {
   in esPlugin rec {
     pluginName = "search-guard";
     version =
+      # https://docs.search-guard.com/latest/search-guard-versions
       if esVersion == "7.3.1" then "${esVersion}-37.0.0"
       else if esVersion == "6.8.3" then "${esVersion}-25.5"
       else throw "unsupported version ${esVersion} for plugin ${pluginName}";
@@ -127,7 +128,7 @@ in {
         else throw "unsupported version ${version} for plugin ${pluginName}";
     };
     meta = with lib; {
-      homepage = https://github.com/floragunncom/search-guard;
+      homepage = https://search-guard.com;
       description = "Elasticsearch plugin that offers encryption, authentication, and authorisation. ";
       license = licenses.asl20;
     };
