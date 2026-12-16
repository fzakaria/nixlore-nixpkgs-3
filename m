From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] imagemagick: add more explicit delegates to help with cross
Date: Wed, 16 Dec 2026 14:05:23 +0000
Message-ID: <603207.patch.7adde48b046c@nixpkgs.nixlore.dev>
In-Reply-To: <603207@nixpkgs.nixlore.dev>
References: <603207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603207/commits/7adde48b046c203be5f3514129a47f0ad453bc54
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imagemagick/package.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/by-name/im/imagemagick/package.nix b/pkgs/by-name/im/imagemagick/package.nix
index 64802db76406..9a605a129f6b 100644
--- a/pkgs/by-name/im/imagemagick/package.nix
+++ b/pkgs/by-name/im/imagemagick/package.nix
@@ -93,6 +93,23 @@ stdenv.mkDerivation (finalAttrs: {
     "MVDelegate=${lib.getExe' coreutils "mv"}"
     "RMDelegate=${lib.getExe' coreutils "rm"}"
     "MKDIRDelegate=${lib.getExe' coreutils "mkdir"}"
+    # also specify delegates explicitly for other supported programs, otherwise
+    # they will use impure commands instead of full paths (or build packages
+    # in case of cross).
+    "WWWDecodeDelegate=${lib.getExe curl}"
+    "TraceEncodeDelegate=${lib.getExe' potrace "potrace"}"
+  ]
+  ++ lib.optionals librsvgSupport [
+    "RSVGDecodeDelegate=${lib.getExe librsvg}"
+  ]
+  ++ lib.optionals libwebpSupport [
+    "WebPDecodeDelegate=${lib.getExe' libwebp "dwebp"}"
+    "WebPEncodeDelegate=${lib.getExe' libwebp "cwebp"}"
+  ]
+  ++ lib.optionals ghostscriptSupport [
+    "PSDelegate=${lib.getExe' ghostscript "gs"}"
+  ]
+  ++ [
     "--with-frozenpaths"
     "--with-gcc-arch=generic"
     (lib.withFeature librsvgSupport "rsvg")
