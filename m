From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freshfetch: drop
Date: Fri, 25 Dec 2026 23:48:01 +0000
Message-ID: <607449.patch.1720c6e46a11@nixpkgs.nixlore.dev>
In-Reply-To: <607449@nixpkgs.nixlore.dev>
References: <607449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607449/commits/1720c6e46a11e843e87c89c7a71a03305a87f443
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freshfetch/package.nix | 30 --------------------------
 pkgs/top-level/aliases.nix             |  1 +
 2 files changed, 1 insertion(+), 30 deletions(-)
 delete mode 100644 pkgs/by-name/fr/freshfetch/package.nix

diff --git a/pkgs/by-name/fr/freshfetch/package.nix b/pkgs/by-name/fr/freshfetch/package.nix
deleted file mode 100644
index 0e7911b864dd..000000000000
--- a/pkgs/by-name/fr/freshfetch/package.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "freshfetch";
-  version = "0.2.0";
-
-  src = fetchFromGitHub {
-    owner = "k4rakara";
-    repo = "freshfetch";
-    rev = "v${finalAttrs.version}";
-    sha256 = "1l9zngr5l12g71j85iyph4jjri3crxc2pi9q0gczrrzvs03439mn";
-  };
-
-  cargoHash = "sha256-LKltHVig33zUSWoRgCb1BgeKiJsDnlYEuPfQfrnhafI=";
-
-  # freshfetch depends on rust nightly features
-  env.RUSTC_BOOTSTRAP = 1;
-
-  meta = {
-    description = "Fresh take on neofetch";
-    homepage = "https://github.com/k4rakara/freshfetch";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-    mainProgram = "freshfetch";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index b5b3c330cc3f..f3a7f40315ff 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1044,6 +1044,7 @@ mapAliases {
   freenet = warnAlias "freenet has been renamed to hyphanet" hyphanet; # Added 2026-08-19
   freerdp3 = throw "'freerdp3' has been renamed to/replaced by 'freerdp'"; # Converted to throw 2025-10-27
   freerdpUnstable = throw "'freerdpUnstable' has been renamed to/replaced by 'freerdp'"; # Converted to throw 2025-10-27
+  freshfetch = throw "'freshfetch' has been removed because it was unmaintained upstream. Consider using 'fastfetch', 'macchina' or the 'neowofetch' fork provided by 'hyfetch' instead."; # Added 2026-12-26
   frozen-bubble = throw "'frozen-bubble' has been removed because it is broken and unmaintained"; # Added 2026-05-17
   frugal = throw "'frugal' was removed because upstream has been pulled"; # Added 2025-12-20
   fscrypt-experimental = warnAlias "'fscrypt-experimental' has been renamed to/replaced by 'fscrypt'" fscrypt; # Added 2026-01-19
