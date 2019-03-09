From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Replace deprecated py.test command with pytest
Date: Sat, 09 Mar 2019 13:43:53 +0000
Message-ID: <57119.patch.47dd2b4c6ec5@nixpkgs.nixlore.dev>
In-Reply-To: <57119@nixpkgs.nixlore.dev>
References: <57119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57119/commits/47dd2b4c6ec5717faeb9faddbf5d44fdb1876a5e
X-GitHub-Login: sveitser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: sveitser <sveitser@gmail.com>
---
 pkgs/development/python-modules/rfc3986/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/rfc3986/default.nix b/pkgs/development/python-modules/rfc3986/default.nix
index 2b1d769ea0c3..4ffb182626c3 100644
--- a/pkgs/development/python-modules/rfc3986/default.nix
+++ b/pkgs/development/python-modules/rfc3986/default.nix
@@ -12,7 +12,7 @@ buildPythonPackage rec {
 
   checkInputs = [ pytest ];
   checkPhase = ''
-    py.test
+    pytest
   '';
 
   meta = with stdenv.lib; {
