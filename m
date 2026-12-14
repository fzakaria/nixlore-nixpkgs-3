From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] outfieldr: drop
Date: Mon, 14 Dec 2026 19:41:07 +0000
Message-ID: <602442.patch.fd8249af0257@nixpkgs.nixlore.dev>
In-Reply-To: <602442@nixpkgs.nixlore.dev>
References: <602442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602442/commits/fd8249af025740991629e929db3e305ad71d7cb0
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ou/outfieldr/package.nix | 34 ---------------------------
 pkgs/top-level/aliases.nix            |  1 +
 2 files changed, 1 insertion(+), 34 deletions(-)
 delete mode 100644 pkgs/by-name/ou/outfieldr/package.nix

diff --git a/pkgs/by-name/ou/outfieldr/package.nix b/pkgs/by-name/ou/outfieldr/package.nix
deleted file mode 100644
index 08f2a011a238..000000000000
--- a/pkgs/by-name/ou/outfieldr/package.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  fetchFromGitLab,
-  stdenv,
-  zig_0_14,
-}:
-
-let
-  zig = zig_0_14;
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "outfieldr";
-  version = "1.1.1";
-
-  src = fetchFromGitLab {
-    owner = "ve-nt";
-    repo = "outfieldr";
-    rev = finalAttrs.version;
-    hash = "sha256-rokGB1be09ExK9VH5tCW8ccZiIMd3A9pbuMFrOouhOc=";
-  };
-
-  nativeBuildInputs = [
-    zig
-  ];
-
-  meta = {
-    description = "TLDR client written in Zig";
-    homepage = "https://gitlab.com/ve-nt/outfieldr";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ hasnep ];
-    mainProgram = "tldr";
-    inherit (zig.meta) platforms;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 7b2c86fe088a..d9efd0e42d75 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2199,6 +2199,7 @@ mapAliases {
   ossec-agent = throw "'ossec-agent' has been removed due to lack of maintenance"; # Added 2025-11-08
   ossec-server = throw "'ossec-server' has been removed due to lack of maintenance"; # Added 2025-11-08
   otfcc = throw "'otfcc' has been removed as it was archived in 2022 and has known vulnerabilities"; # Added 2026-11-30
+  outfieldr = throw "'outfieldr' has been removed as it depended on Zig 0.14"; # Added 2026-12-14
   overrideLibcxx = throw "overrideLibcxx has been removed, as it was no longer used and Darwin now uses libc++ from the latest SDK; see the Nixpkgs 25.11 release notes for details"; # Added 2025-09-15
   overrideSDK = throw "overrideSDK has been removed as it was a legacy compatibility stub. See <https://nixos.org/manual/nixpkgs/stable/#sec-darwin-legacy-frameworks-overrides> for migration instructions"; # Added 2025-08-04
   owl = throw "'owl' has been removed as it was broken and unmaintained upstream"; # Added 2026-05-24
