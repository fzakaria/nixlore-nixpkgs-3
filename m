From: "Sebastian Jordan" <sebastian.jordan.mail@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nix-prefetch-github: Remove propagatedBuildInputs `requests'
Date: Mon, 17 Jun 2019 16:40:51 +0000
Message-ID: <63349.patch.08dbc6097423@nixpkgs.nixlore.dev>
In-Reply-To: <63349@nixpkgs.nixlore.dev>
References: <63349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63349/commits/08dbc6097423baeb8529e758f470af983fbaab50
X-GitHub-Login: seppeljordan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`requests' is no longer required per setup.cfg
---
 pkgs/build-support/nix-prefetch-github/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/build-support/nix-prefetch-github/default.nix b/pkgs/build-support/nix-prefetch-github/default.nix
index 7de30d573bf3..3c5cbe2b4928 100644
--- a/pkgs/build-support/nix-prefetch-github/default.nix
+++ b/pkgs/build-support/nix-prefetch-github/default.nix
@@ -19,7 +19,6 @@ python3.pkgs.buildPythonApplication rec {
     click
     effect
     jinja2
-    requests
   ];
   meta = with stdenv.lib; {
     description = "Prefetch sources from github";
