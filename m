From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rivalcfg: enable tests
Date: Fri, 25 Dec 2026 23:50:24 +0000
Message-ID: <607451.patch.0fce2c822946@nixpkgs.nixlore.dev>
In-Reply-To: <607451@nixpkgs.nixlore.dev>
References: <607451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607451/commits/0fce2c822946f3c3a1936d1647653dd0414b789b
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/ri/rivalcfg/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ri/rivalcfg/package.nix b/pkgs/by-name/ri/rivalcfg/package.nix
index 0cebc2430c6e..5a5439da6846 100644
--- a/pkgs/by-name/ri/rivalcfg/package.nix
+++ b/pkgs/by-name/ri/rivalcfg/package.nix
@@ -28,8 +28,11 @@ python3Packages.buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  # tests are broken
-  doCheck = false;
+  # Same as upstream's noxfile.py
+  env = {
+    RIVALCFG_DRY = "1";
+    RIVALCFG_DEBUG_NO_COMMAND_DELAY = "1";
+  };
 
   postInstall = ''
     mkdir -p $out/lib/udev/rules.d
