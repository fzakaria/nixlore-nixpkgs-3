From: "sebsgent" <sebsgent@seberm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rtl: document npmDepsFetcherVersion
Date: Sun, 27 Dec 2026 14:20:40 +0000
Message-ID: <608069.patch.3e01755eb9fb@nixpkgs.nixlore.dev>
In-Reply-To: <608069@nixpkgs.nixlore.dev>
References: <608069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608069/commits/3e01755eb9fbab9806d8bac020de985306650c1e
X-GitHub-Login: sebsgent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/npm/cli/issues/9996
https://github.com/Ride-The-Lightning/RTL/pull/1891

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/rt/rtl/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/rt/rtl/package.nix b/pkgs/by-name/rt/rtl/package.nix
index 03f9d1cf7f19..590bee3c3cdc 100644
--- a/pkgs/by-name/rt/rtl/package.nix
+++ b/pkgs/by-name/rt/rtl/package.nix
@@ -31,6 +31,9 @@ buildNpmPackage (finalAttrs: {
   # Match upstream's Docker image and its supported Node.js versions.
   nodejs = nodejs_24;
 
+  # npm requests registry metadata for some locked packages because of conflicting overrides
+  # (https://github.com/npm/cli/issues/9996). Version 2 also caches that metadata.
+  # Remove once a release includes https://github.com/Ride-The-Lightning/RTL/pull/1891.
   npmDepsFetcherVersion = 2;
   npmDepsHash = "sha256-rcjF/Ch99YVR+sKGeqx/QCCV+uqgKKORxzAWkdqjB6Y=";
   # Some dependencies require Angular 21, while upstream still uses Angular 20.
