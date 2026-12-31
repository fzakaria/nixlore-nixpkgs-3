From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] trzsz-ssh: enable version check
Date: Thu, 31 Dec 2026 11:24:34 +0000
Message-ID: <609787.patch.ae68517bfb0f@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/ae68517bfb0fcd6f137878afebe432c815d0fa5a
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112434._P3shSHczzfkOJ47EGBLCJ0lc1eRzmJgXsmf0IELc00@z>

Signed-off-by: faukah <fau@faukah.com>
Change-Id: Icd08740c6dcf40bc366734b0bc4bc94e6a6a6964
---
 pkgs/by-name/tr/trzsz-ssh/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/trzsz-ssh/package.nix b/pkgs/by-name/tr/trzsz-ssh/package.nix
index 7c0a99754d9c..3d9219a48ab6 100644
--- a/pkgs/by-name/tr/trzsz-ssh/package.nix
+++ b/pkgs/by-name/tr/trzsz-ssh/package.nix
@@ -27,9 +27,9 @@ buildGoModule (finalAttrs: {
   # Allow tests to bind to localhost in the Darwin sandbox
   __darwinAllowLocalNetworking = true;
 
-  nativeCheckInputs = [
-    versionCheckHook
-  ];
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-v";
 
   passthru.updateScript = nix-update-script { };
 
