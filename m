From: "George Sleen" <147893275+georgeSleen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dosfstools: fix fsck.fat overwriting unrelated files
Date: Tue, 29 Dec 2026 03:55:44 +0000
Message-ID: <608796.patch.2b0a6deadfc3@nixpkgs.nixlore.dev>
In-Reply-To: <608796@nixpkgs.nixlore.dev>
References: <608796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608796/commits/2b0a6deadfc32842868fd15c7817f7773b7ad764
X-GitHub-Login: georgesleen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/do/dosfstools/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/do/dosfstools/package.nix b/pkgs/by-name/do/dosfstools/package.nix
index c7ae0ae954ca..b514f09ba0a2 100644
--- a/pkgs/by-name/do/dosfstools/package.nix
+++ b/pkgs/by-name/do/dosfstools/package.nix
@@ -43,6 +43,17 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/dosfstools/dosfstools/commit/8da7bc93315cb0c32ad868f17808468b81fa76ec.patch";
       sha256 = "sha256-Quegj5uYZgACgjSZef6cjrWQ64SToGQxbxyqCdl8C7o=";
     })
+    # prevent fsck.fat from overwriting unrelated files, and test for it
+    # https://github.com/dosfstools/dosfstools/pull/234
+    # TODO: remove on the next release
+    (fetchpatch {
+      url = "https://github.com/dosfstools/dosfstools/commit/624a88a515138679c2779043b2382cfebfae8697.patch";
+      hash = "sha256-SXGRBH3dBjVTAtkjGF+OOBxMNSHbZV5g0XsgFULh7JU=";
+    })
+    (fetchpatch {
+      url = "https://github.com/dosfstools/dosfstools/commit/0104681df28f2818627f9968c36bb3914d86bd2f.patch";
+      hash = "sha256-RCRp+BFomAHyQsjeRsun0f60QryxqUvMUXk8iD9N3wc=";
+    })
   ];
 
   nativeBuildInputs = [
