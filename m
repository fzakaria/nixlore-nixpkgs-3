From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/30] license_finder: pin to ruby 3.4
Date: Wed, 03 Jun 2026 06:03:58 +0000
Message-ID: <527421.patch.5f4f3e0a2953@nixpkgs.nixlore.dev>
In-Reply-To: <527421@nixpkgs.nixlore.dev>
References: <527421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527421/commits/5f4f3e0a2953ef82efbf5a6e8b302bfb1c215bf8
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/license_finder/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/license_finder/package.nix b/pkgs/by-name/li/license_finder/package.nix
index 2b3247c504df..3dd69cd1f4a7 100644
--- a/pkgs/by-name/li/license_finder/package.nix
+++ b/pkgs/by-name/li/license_finder/package.nix
@@ -2,13 +2,13 @@
   lib,
   bundlerEnv,
   bundlerUpdateScript,
-  ruby,
+  ruby_3_4,
 }:
 
 bundlerEnv {
   pname = "license_finder";
 
-  inherit ruby;
+  ruby = ruby_3_4;
   gemdir = ./.;
 
   passthru.updateScript = bundlerUpdateScript "license_finder";
