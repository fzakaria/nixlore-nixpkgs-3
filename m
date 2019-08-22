From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] Use normal 'buildInputs'
Date: Thu, 22 Aug 2019 06:35:54 +0000
Message-ID: <67233.patch.7bf469545754@nixpkgs.nixlore.dev>
In-Reply-To: <67233@nixpkgs.nixlore.dev>
References: <67233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67233/commits/7bf46954575403cb6f862cdebda6acdf6c73e5ba
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/p2p/stig/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/p2p/stig/default.nix b/pkgs/applications/networking/p2p/stig/default.nix
index 8c30cf0cb6d8..bfdc1edd8e95 100644
--- a/pkgs/applications/networking/p2p/stig/default.nix
+++ b/pkgs/applications/networking/p2p/stig/default.nix
@@ -21,7 +21,7 @@ python.pkgs.buildPythonApplication rec {
       --replace "urwidtrees>=1.0.3dev0" "urwidtrees"
   '';
 
-  with python3.pkgs; propagatedBuildInputs = [
+  with python3.pkgs; buildInputs = [
     urwid
     urwidtrees
     aiohttp
