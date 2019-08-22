From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] Use `with python.pkgs` and not `python3.pkgs`
Date: Thu, 22 Aug 2019 06:35:56 +0000
Message-ID: <67233.patch.c7d6099c2d1d@nixpkgs.nixlore.dev>
In-Reply-To: <67233@nixpkgs.nixlore.dev>
References: <67233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67233/commits/c7d6099c2d1d8fc0b30fd85b51a59c669eb61a15
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/p2p/stig/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/p2p/stig/default.nix b/pkgs/applications/networking/p2p/stig/default.nix
index 2fea5777d481..263032baab9d 100644
--- a/pkgs/applications/networking/p2p/stig/default.nix
+++ b/pkgs/applications/networking/p2p/stig/default.nix
@@ -21,7 +21,7 @@ python.pkgs.buildPythonApplication rec {
       --replace "urwidtrees>=1.0.3dev0" "urwidtrees"
   '';
 
-  with python3.pkgs; buildInputs = [
+  buildInputs = with python.pkgs; [
     urwid
     urwidtrees
     aiohttp
@@ -33,7 +33,7 @@ python.pkgs.buildPythonApplication rec {
     setproctitle
   ];
 
-  checkInputs = [
+  checkInputs = with python.pkgs; [
     asynctest
     pytest
   ];
