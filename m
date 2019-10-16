From: "Jason Samsa" <jsamsa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oracle-instantclient: Fix path for darwin downloads
Date: Wed, 16 Oct 2019 22:01:35 +0000
Message-ID: <71268.patch.6fd2b74cae45@nixpkgs.nixlore.dev>
In-Reply-To: <71268@nixpkgs.nixlore.dev>
References: <71268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71268/commits/6fd2b74cae459d6121a56f830c04e25dc683ef7d
X-GitHub-Login: jsamsa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/oracle-instantclient/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/oracle-instantclient/default.nix b/pkgs/development/libraries/oracle-instantclient/default.nix
index a7865fc7f4be..aba9c75ad465 100644
--- a/pkgs/development/libraries/oracle-instantclient/default.nix
+++ b/pkgs/development/libraries/oracle-instantclient/default.nix
@@ -53,7 +53,7 @@ let
 
   shortArch = {
     x86_64-linux = "linux";
-    x86_64-darwin = "macos";
+    x86_64-darwin = "mac";
   }.${stdenv.hostPlatform.system} or throwSystem;
 
   # calculate the filename of a single zip file
