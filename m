From: "Eelco Dolstra" <edolstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] php: Add a dev output
Date: Fri, 08 Sep 2017 16:04:54 +0000
Message-ID: <29124.patch.bccb9366a76f@nixpkgs.nixlore.dev>
In-Reply-To: <29124@nixpkgs.nixlore.dev>
References: <29124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29124/commits/bccb9366a76f173966ee8ce7054130207d2b2eb8
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reduces the closure size from 438 to 174 MiB.

(cherry picked from commit b751036a747222822594e875604c0d9cdc3f798e)
---
 pkgs/development/interpreters/php/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index 7b1379ae6d7c..c3f56b4c6649 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -308,6 +308,8 @@ let
 
       stripDebugList = "bin sbin lib modules";
 
+      outputs = [ "out" "dev" ];
+
     });
 
 in {
