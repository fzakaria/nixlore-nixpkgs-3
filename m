From: "Username404-59" <w.iron.zombie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kcc: disable metadata check
Date: Tue, 29 Dec 2026 00:03:26 +0000
Message-ID: <608738.patch.464b743cce03@nixpkgs.nixlore.dev>
In-Reply-To: <608738@nixpkgs.nixlore.dev>
References: <608738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608738/commits/464b743cce03d0bfc61887c7f8c7b0389acc8c99
X-GitHub-Login: Username404-59
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kc/kcc/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/kc/kcc/package.nix b/pkgs/by-name/kc/kcc/package.nix
index 1f50bbfb05c3..1ad1ac488da9 100644
--- a/pkgs/by-name/kc/kcc/package.nix
+++ b/pkgs/by-name/kc/kcc/package.nix
@@ -56,6 +56,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     "pymupdf" # Fixes an error about pymupdf-light
   ];
 
+  # Python project is called KindleComicConverter but people would expect kcc
+  dontCheckPythonMetadata = true;
+
   # Note: python scripts wouldn't get wrapped anyway, but let's be explicit about it
   dontWrapQtApps = true;
 
