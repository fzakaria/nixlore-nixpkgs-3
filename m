From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] gitaly: Copy gem files into bundler env instead of symlinking
Date: Mon, 02 Mar 2020 20:41:16 +0000
Message-ID: <81556.patch.ea2218e33c72@nixpkgs.nixlore.dev>
In-Reply-To: <81556@nixpkgs.nixlore.dev>
References: <81556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81556/commits/ea2218e33c72e884705e6e21634a1078af8e7b13
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes issue #79374, where gitaly prints warning messages on the
client side when running push or fetch.
---
 pkgs/applications/version-management/gitlab/gitaly/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/version-management/gitlab/gitaly/default.nix b/pkgs/applications/version-management/gitlab/gitaly/default.nix
index 1e77176ec6e8..bac51cd278c2 100644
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
