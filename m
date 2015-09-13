From: "devhell" <^@regexmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syncthing: 0.11.24 -> 0.11.25
Date: Sun, 13 Sep 2015 20:52:44 +0000
Message-ID: <9844.patch.23b2a3a1ccaf@nixpkgs.nixlore.dev>
In-Reply-To: <9844@nixpkgs.nixlore.dev>
References: <9844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9844/commits/23b2a3a1ccaf8a7428fd1db92995f93df5b84e56
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the changelog:
 - Fix incorrect "out of disk space" error when pulling files.
---
 pkgs/top-level/go-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index 84c6bf2fb1b4..b3318dd84f2c 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -2747,10 +2747,10 @@ let
   };
 
   syncthing = buildFromGitHub {
-    rev = "v0.11.24";
+    rev = "v0.11.25";
     owner = "syncthing";
     repo = "syncthing";
-    sha256 = "02hmjx9m6zcf3pl1991fmidr0jbbf0zxafk0m9iwrdd40m77m2dj";
+    sha256 = "17phkj0dxzc1j755ddpf15rq34yp52pw2lx9kpg7gyc9qp0pzacl";
     doCheck = false; # Tests are currently broken for 32-bit but they are benign
     buildInputs = [
       go-lz4 du luhn xdr snappy ratelimit osext syncthing-protocol relaysrv
