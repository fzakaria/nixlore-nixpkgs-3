From: "Daniel Fox Franke" <dfoxfranke@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cromfs: build with gcc48
Date: Sat, 29 Aug 2015 04:01:13 +0000
Message-ID: <9512.patch.f28fa6c370b4@nixpkgs.nixlore.dev>
In-Reply-To: <9512@nixpkgs.nixlore.dev>
References: <9512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9512/commits/f28fa6c370b4ee1dfc2fd2ec97aeab6e85952c77
X-GitHub-Login: dfoxfranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gcc49 fails with an internal error on i686-linux: http://hydra.nixos.org/build/25154196/nixlog/1
---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e1c50957d003..6e4b76400019 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1191,7 +1191,9 @@ let
 
   crackxls = callPackage ../tools/security/crackxls { };
 
-  cromfs = callPackage ../tools/archivers/cromfs { };
+  cromfs = callPackage ../tools/archivers/cromfs {
+    stdenv = overrideCC stdenv gcc48;
+  };
 
   cron = callPackage ../tools/system/cron { };
 
