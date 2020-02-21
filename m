From: "Vincent Breitmoser" <look@my.amazin.horse>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] sphinxsearch: add optional support for xmlpipe2
Date: Fri, 21 Feb 2020 13:14:07 +0000
Message-ID: <80727.patch.f70dbff52912@nixpkgs.nixlore.dev>
In-Reply-To: <80727@nixpkgs.nixlore.dev>
References: <80727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80727/commits/f70dbff52912153c4ff6b21108dfd40ee6c091fe
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/search/sphinxsearch/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/search/sphinxsearch/default.nix b/pkgs/servers/search/sphinxsearch/default.nix
index bcba015333f4..cee94bc81d58 100644
--- a/pkgs/servers/search/sphinxsearch/default.nix
+++ b/pkgs/servers/search/sphinxsearch/default.nix
@@ -1,4 +1,5 @@
-{ stdenv, fetchurl, pkg-config, libmysqlclient,
+{ stdenv, fetchurl, pkg-config, expat, libmysqlclient,
+  enableXmlpipe2 ? false,
   enableMysql ? true
 }:
 
@@ -24,6 +25,8 @@ stdenv.mkDerivation rec {
 
   buildInputs = stdenv.lib.optionals enableMysql [
     libmysqlclient
+  ] ++ stdenv.lib.optionals enableXmlpipe2 [
+    expat
   ];
 
   meta = {
