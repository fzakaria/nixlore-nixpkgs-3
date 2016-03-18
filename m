From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mongodb: pin boost version to 1.59
Date: Fri, 18 Mar 2016 16:22:13 +0000
Message-ID: <14022.patch.06ec9d4660b7@nixpkgs.nixlore.dev>
In-Reply-To: <14022@nixpkgs.nixlore.dev>
References: <14022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14022/commits/06ec9d4660b79f53d801ba38caefad61779ec52c
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://hydra.nixos.org/build/33395929/nixlog/1/raw

Fix suggested by @peti
---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9610976ca2b4..3a85206aa94d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9801,6 +9801,7 @@ let
 
   mongodb = callPackage ../servers/nosql/mongodb {
     sasl = cyrus_sasl;
+    boost = boost159;
   };
 
   riak = callPackage ../servers/nosql/riak/1.3.1.nix { };
