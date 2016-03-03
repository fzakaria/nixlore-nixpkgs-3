From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] khard: remove dependency to vdirsyncer
Date: Thu, 03 Mar 2016 15:31:31 +0000
Message-ID: <13646.patch.c8698919da50@nixpkgs.nixlore.dev>
In-Reply-To: <13646@nixpkgs.nixlore.dev>
References: <13646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13646/commits/c8698919da508698d8785238d7590e1cbea16566
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

khard and vdirsyncer can be used together, but there are no real
dependency between them.
---
 pkgs/applications/misc/khard/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/applications/misc/khard/default.nix b/pkgs/applications/misc/khard/default.nix
index a10d434a70d3..2cb235105588 100644
--- a/pkgs/applications/misc/khard/default.nix
+++ b/pkgs/applications/misc/khard/default.nix
@@ -18,10 +18,6 @@ pythonPackages.buildPythonApplication rec {
     pyyaml
   ];
 
-  buildInputs = with pythonPackages; [
-    pkgs.vdirsyncer
-  ];
-
   meta = {
     homepage = https://github.com/scheibler/khard;
     description = "Console carddav client";
