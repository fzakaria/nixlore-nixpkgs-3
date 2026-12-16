From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] twemoji-color-font: set __structuredAttrs, strictDeps
Date: Wed, 16 Dec 2026 23:28:31 +0000
Message-ID: <603449.patch.d0497e3ff7b1@nixpkgs.nixlore.dev>
In-Reply-To: <603449@nixpkgs.nixlore.dev>
References: <603449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603449/commits/d0497e3ff7b1693ba543abb533dd076f4769b3bd
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tw/twemoji-color-font/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/tw/twemoji-color-font/package.nix b/pkgs/by-name/tw/twemoji-color-font/package.nix
index bd7cd122afcc..beea56086d42 100644
--- a/pkgs/by-name/tw/twemoji-color-font/package.nix
+++ b/pkgs/by-name/tw/twemoji-color-font/package.nix
@@ -10,6 +10,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "twemoji-color-font";
   version = "15.1.0";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   # We fetch the prebuilt font because building it takes 1.5 hours on hydra.
   # Relevant issue: https://github.com/NixOS/nixpkgs/issues/97871
   src = fetchzip {
