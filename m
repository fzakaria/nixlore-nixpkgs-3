From: "Matt Dembiczak" <matt@dembiczak.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] passage: fix platform script path
Date: Sat, 21 Nov 2026 12:31:26 +0000
Message-ID: <591265.patch.02bb5ecd03b3@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/02bb5ecd03b307366231b71ab061880c4fd22662
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (Gemini 4 Neon)
---
 pkgs/by-name/pa/passage/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/passage/package.nix b/pkgs/by-name/pa/passage/package.nix
index 72f556375c96..0914fa193258 100644
--- a/pkgs/by-name/pa/passage/package.nix
+++ b/pkgs/by-name/pa/passage/package.nix
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Since we reuse the pass wrapper the extension will also live in its directory not the passage specific one
     substituteInPlace Makefile \
       --replace-fail 's:^SYSTEM_EXTENSION_DIR=.*:SYSTEM_EXTENSION_DIR="$(LIBDIR)/passage/extensions":' "" \
-      --replace-fail '"$(DESTDIR)$(LIBDIR)/passage' '"$(DESTDIR)$(LIBDIR)/password-store'
+      --replace-fail '$(LIBDIR)/passage' '$(LIBDIR)/password-store'
     substituteInPlace src/password-store.sh \
       --replace-fail 'SYSTEM_EXTENSION_DIR=""' 'SYSTEM_EXTENSION_DIR="''${SYSTEM_EXTENSION_DIR:-${placeholder "out"}/lib/password-store/extensions}"'
   '';
