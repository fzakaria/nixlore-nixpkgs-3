From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsv: fix source
Date: Wed, 16 Dec 2026 10:32:58 +0000
Message-ID: <603142.patch.8f283c18dcff@nixpkgs.nixlore.dev>
In-Reply-To: <603142@nixpkgs.nixlore.dev>
References: <603142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603142/commits/8f283c18dcff4a9258f7bfc6242ac9eb52da2017
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Missed this in review for https://github.com/NixOS/nixpkgs/pull/602565
---
 pkgs/by-name/li/libsv/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libsv/package.nix b/pkgs/by-name/li/libsv/package.nix
index e9cb3bc8d9be..c3f5e19477a3 100644
--- a/pkgs/by-name/li/libsv/package.nix
+++ b/pkgs/by-name/li/libsv/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "uael";
     repo = "sv";
-    tag = "v${finalAttrs.version}";
+    tag = "v${lib.versions.majorMinor finalAttrs.version}";
     hash = "sha256-sc7WTRY8XTm5+J+zlS7tGa2f+2d7apj+XHyBafZXXeE=";
   };
 
