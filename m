From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] step-ca: set main.BuildTime to unknown
Date: Wed, 23 Dec 2026 11:36:27 +0000
Message-ID: <606371.patch.e871a908fc7e@nixpkgs.nixlore.dev>
In-Reply-To: <606371@nixpkgs.nixlore.dev>
References: <606371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606371/commits/e871a908fc7eee6be7d1524bab980799c60983c7
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously `step-ca version` would print the current time as the release date.
---
 pkgs/by-name/st/step-ca/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/st/step-ca/package.nix b/pkgs/by-name/st/step-ca/package.nix
index e336eeb03557..6af3370940dd 100644
--- a/pkgs/by-name/st/step-ca/package.nix
+++ b/pkgs/by-name/st/step-ca/package.nix
@@ -32,6 +32,7 @@ buildGoModule (finalAttrs: {
   ldflags = [
     "-w"
     "-X main.Version=${finalAttrs.version}"
+    "-X main.BuildTime=unknown"
   ];
 
   nativeBuildInputs = lib.optionals hsmSupport [ pkg-config ];
