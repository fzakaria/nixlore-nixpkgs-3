From: "Piyush Raj" <hello@piyushraj.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] obs-studio: set withAngleLibs on bundled CEF
Date: Thu, 08 Oct 2026 22:13:22 +0000
Message-ID: <571896.patch.603ffd2cd3b8@nixpkgs.nixlore.dev>
In-Reply-To: <571896@nixpkgs.nixlore.dev>
References: <571896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571896/commits/603ffd2cd3b8925fcae1b572af2ae57a31297006
X-GitHub-Login: 0x48piraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OBS's CEF 7871 still ships libEGL.so and libGLESv2.so.
---
 pkgs/by-name/ob/obs-studio/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ob/obs-studio/package.nix b/pkgs/by-name/ob/obs-studio/package.nix
index 8ae1a48c0883..919912aa5664 100644
--- a/pkgs/by-name/ob/obs-studio/package.nix
+++ b/pkgs/by-name/ob/obs-studio/package.nix
@@ -94,7 +94,7 @@ let
         tar -xf ${cefSrc} -C $out --exclude='._*'
       ''
     else
-      cef-binary.overrideAttrs {
+      (cef-binary.override { withAngleLibs = true; }).overrideAttrs {
         inherit (cefInfo) version;
         src = cefSrc;
       };
