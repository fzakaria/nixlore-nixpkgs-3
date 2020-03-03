From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] gitaly: Copy gem files into bundler env instead of symlinking
Date: Tue, 03 Mar 2020 21:38:12 +0000
Message-ID: <81654.patch.d9ea34986e2e@nixpkgs.nixlore.dev>
In-Reply-To: <81654@nixpkgs.nixlore.dev>
References: <81654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81654/commits/d9ea34986e2e8a6d5545bcbb68eeea0b0e09d79a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes issue #79374, where gitaly prints warning messages on the
client side when running push or fetch.
---
 pkgs/applications/version-management/gitlab/gitaly/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/version-management/gitlab/gitaly/default.nix b/pkgs/applications/version-management/gitlab/gitaly/default.nix
index 205747cfdcc1..cd6dd0247395 100644
--- a/pkgs/applications/version-management/gitlab/gitaly/default.nix
+++ b/pkgs/applications/version-management/gitlab/gitaly/default.nix
@@ -5,6 +5,7 @@ let
   rubyEnv = bundlerEnv rec {
     name = "gitaly-env";
     inherit ruby;
+    copyGemFiles = true;
     gemdir = ./.;
     gemset =
       let x = import (gemdir + "/gemset.nix");
