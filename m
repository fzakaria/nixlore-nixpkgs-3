From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] nh: enable version check
Date: Thu, 31 Dec 2026 11:24:40 +0000
Message-ID: <609787.patch.cc9040232d92@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/cc9040232d92cc55cae7adb80aeb38cd80bc1a0c
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112440.lGhyxctgQuPTkEU6Oj0C4K_zh0DMt0yEm7YIkdr0Kgg@z>

Signed-off-by: faukah <fau@faukah.com>
Change-Id: Ida7504a59641cfaa20272bf477ad83886a6a6964
---
 pkgs/by-name/nh/nh/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/nh/nh/package.nix b/pkgs/by-name/nh/nh/package.nix
index e2ba329c44f6..b885d3587316 100644
--- a/pkgs/by-name/nh/nh/package.nix
+++ b/pkgs/by-name/nh/nh/package.nix
@@ -84,6 +84,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "test_build_sudo_cmd_with_nix_config_spaces"
   ];
 
+  doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
   postInstall =
