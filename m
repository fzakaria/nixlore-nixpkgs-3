From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] imagemagick: add missing coreutils delegate
Date: Wed, 16 Dec 2026 14:05:22 +0000
Message-ID: <603207.patch.bd14aa56a216@nixpkgs.nixlore.dev>
In-Reply-To: <603207@nixpkgs.nixlore.dev>
References: <603207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603207/commits/bd14aa56a216b30a3edd9039ab42fa469c232333
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imagemagick/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/im/imagemagick/package.nix b/pkgs/by-name/im/imagemagick/package.nix
index aadadcf3314c..64802db76406 100644
--- a/pkgs/by-name/im/imagemagick/package.nix
+++ b/pkgs/by-name/im/imagemagick/package.nix
@@ -92,6 +92,7 @@ stdenv.mkDerivation (finalAttrs: {
     # coreutils for filetypes it doesn't natively support.
     "MVDelegate=${lib.getExe' coreutils "mv"}"
     "RMDelegate=${lib.getExe' coreutils "rm"}"
+    "MKDIRDelegate=${lib.getExe' coreutils "mkdir"}"
     "--with-frozenpaths"
     "--with-gcc-arch=generic"
     (lib.withFeature librsvgSupport "rsvg")
