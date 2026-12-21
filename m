From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] torsocks: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:30:36 +0000
Message-ID: <605495.patch.4ca57d67675e@nixpkgs.nixlore.dev>
In-Reply-To: <605495@nixpkgs.nixlore.dev>
References: <605495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605495/commits/4ca57d67675e2cc7816aae9f85deb6006063b468
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/to/torsocks/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/to/torsocks/package.nix b/pkgs/by-name/to/torsocks/package.nix
index db78e0a0dc6a..892ca574d76e 100644
--- a/pkgs/by-name/to/torsocks/package.nix
+++ b/pkgs/by-name/to/torsocks/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitLab,
   fetchpatch,
   autoreconfHook,
+  bashNonInteractive,
   libcap,
   nix-update-script,
   versionCheckHook,
@@ -22,8 +23,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-um5D6d/fzKynfa1kA/VbdnKvAlZ7jQs+pmOgWQMpwgM=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ autoreconfHook ];
 
+  # Shebang of bin/torsocks
+  buildInputs = [ bashNonInteractive ];
+
   patches = [
     # tsocks_libc_accept4 only exists on Linux, use tsocks_libc_accept on other platforms
     (fetchpatch {
