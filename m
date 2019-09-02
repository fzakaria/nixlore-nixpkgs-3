From: "Sebastian Jordan" <sebastian.jordan.mail@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nix-prefetch-github: Remove propagatedBuildInputs `requests'
Date: Mon, 02 Sep 2019 12:42:15 +0000
Message-ID: <67944.patch.06c51d446ddd@nixpkgs.nixlore.dev>
In-Reply-To: <67944@nixpkgs.nixlore.dev>
References: <67944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67944/commits/06c51d446dddb714d68521ff46ba18f9bf1e48fd
X-GitHub-Login: seppeljordan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`requests' is no longer required per setup.cfg

(cherry picked from commit 08dbc6097423baeb8529e758f470af983fbaab50)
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
