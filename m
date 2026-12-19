From: "Matt Dembiczak" <matt@dembiczak.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] passage: fix platform script path
Date: Sat, 19 Dec 2026 05:00:24 +0000
Message-ID: <604517.patch.02bb5ecd03b3@nixpkgs.nixlore.dev>
In-Reply-To: <604517@nixpkgs.nixlore.dev>
References: <604517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604517/commits/02bb5ecd03b307366231b71ab061880c4fd22662
X-GitHub-Login: mojadem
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
