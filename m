From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] Use with python3.pkgs in smaller scopes
Date: Thu, 22 Aug 2019 06:35:52 +0000
Message-ID: <67233.patch.28846728b19e@nixpkgs.nixlore.dev>
In-Reply-To: <67233@nixpkgs.nixlore.dev>
References: <67233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67233/commits/28846728b19e290d23f450f24dda8fbc5eb8d601
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/p2p/stig/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/p2p/stig/default.nix b/pkgs/applications/networking/p2p/stig/default.nix
index 8799759c712f..196c931359ac 100644
--- a/pkgs/applications/networking/p2p/stig/default.nix
+++ b/pkgs/applications/networking/p2p/stig/default.nix
@@ -3,7 +3,7 @@
 , python
 }:
 
-with python.pkgs; buildPythonApplication rec {
+python.pkgs.buildPythonApplication rec {
   pname = "stig";
   version = "0.10.1a";
 
@@ -19,7 +19,7 @@ with python.pkgs; buildPythonApplication rec {
       --replace "urwidtrees>=1.0.3dev0" "urwidtrees"
   '';
 
-  propagatedBuildInputs = [
+  with python3.pkgs; propagatedBuildInputs = [
     urwid
     urwidtrees
     aiohttp
