From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] dt: drop
Date: Mon, 14 Dec 2026 19:41:05 +0000
Message-ID: <602442.patch.9c37bbb58876@nixpkgs.nixlore.dev>
In-Reply-To: <602442@nixpkgs.nixlore.dev>
References: <602442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602442/commits/9c37bbb588760fa30cabbdd366b3f9805c91994d
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dt/dt/package.nix | 44 ----------------------------------
 pkgs/top-level/aliases.nix     |  1 +
 2 files changed, 1 insertion(+), 44 deletions(-)
 delete mode 100644 pkgs/by-name/dt/dt/package.nix

diff --git a/pkgs/by-name/dt/dt/package.nix b/pkgs/by-name/dt/dt/package.nix
deleted file mode 100644
index 27c77c04b833..000000000000
--- a/pkgs/by-name/dt/dt/package.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  zig_0_14,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "dt";
-  version = "1.3.1-unstable-2025-06-20";
-
-  src = fetchFromGitHub {
-    owner = "so-dang-cool";
-    repo = "dt";
-    rev = "7b87e3e012439179772617814cb7d001928d6868";
-    hash = "sha256-m3tpnPzgkZw7PR9+bnjbKWcvyfO91F0pucSLRJgiHhw=";
-  };
-
-  nativeBuildInputs = [ zig_0_14 ];
-
-  meta = {
-    homepage = "https://dt.plumbing";
-    description = "Duct tape for your unix pipes";
-    longDescription = ''
-      dt is a utility and programming language. The utility is intended for
-      ergonomic in-the-shell execution. The language is straightforward (in
-      the most literal sense) with a minimal syntax that allows for
-      high-level, higher-order programming.
-
-      It's meant to supplement (not replace!) other tools like awk, sed,
-      xargs, and shell built-ins. Something like the Perl one-liners popular
-      yesteryear, but hopefully easier to read and reason through.
-
-      In short, dt is intended to be generally useful, with zero pretense of
-      elegance.
-    '';
-    # TODO: uncomment when dt pushes a new release
-    # changelog = "https://github.com/so-dang-cool/dt/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ booniepepper ];
-    platforms = lib.platforms.unix;
-    mainProgram = "dt";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ad67f38521be..cd839ae28f1e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -799,6 +799,7 @@ mapAliases {
   dsearch = warnAlias "'dsearch' has been renamed to 'dux-search'" dux-search; # Added 2026-10-20
   dsniff = throw "'dsniff' has been removed because it is unmaintained upstream and insecure C code parsing network packets as root. See CVE-2026-134753 for example. When one of the peers is on localhost, some of dsniff functionality is covered by `ss --kill` from 'iproute2' and 'mitmproxy'."; # Added 2026-11-27
   dspam = throw "'dspam' has been removed because upstream development ceased and the project has no active maintainer; consider another maintained spam filter."; # Added 2026-11-13
+  dt = throw "'dt' has been removed as it depended on Zig 0.14"; # Added 2026-12-14
   dtv-scan-tables_linuxtv = throw "'dtv-scan-tables_linuxtv' has been renamed to/replaced by 'dtv-scan-tables'"; # Converted to throw 2025-10-27
   dtv-scan-tables_tvheadend = throw "'dtv-scan-tables_tvheadend' has been renamed to/replaced by 'dtv-scan-tables'"; # Converted to throw 2025-10-27
   du-dust = throw "'du-dust' has been renamed to/replaced by 'dust'"; # Converted to throw 2025-10-27
