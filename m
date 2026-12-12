From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] nototools: don't check Python metadata
Date: Sat, 12 Dec 2026 15:19:33 +0000
Message-ID: <601400.patch.8e3c16dd8029@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/8e3c16dd8029a1dd469a2afae915c0a74ff72497
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151933.d4GKfpIb_h-VL8KlTo8ZCQJeUk-ebXoQ9fsGSKCQqC4@z>

---
 pkgs/by-name/no/nototools/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/no/nototools/package.nix b/pkgs/by-name/no/nototools/package.nix
index 172a6a52c5a2..de9a1dd31b1d 100644
--- a/pkgs/by-name/no/nototools/package.nix
+++ b/pkgs/by-name/no/nototools/package.nix
@@ -73,6 +73,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonImportsCheck = [ "nototools" ];
 
+  # Python project is called notofonttools
+  dontCheckPythonMetadata = true;
+
   meta = {
     description = "Noto fonts support tools and scripts plus web site generation";
     homepage = "https://github.com/notofonts/nototools";
