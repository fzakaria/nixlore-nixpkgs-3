From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] symlinkJoin: warn on nested lists
Date: Sun, 31 May 2026 12:54:40 +0000
Message-ID: <526354.patch.ed16e20c81c7@nixpkgs.nixlore.dev>
In-Reply-To: <526354@nixpkgs.nixlore.dev>
References: <526354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526354/commits/ed16e20c81c76b2ea5773502fa40aa2ee3508c03
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, if structuredAttrs are enabled, no links will be created
if paths is a nested list.
---
 pkgs/build-support/trivial-builders/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index dcd69ab5f1dc..a142a744a539 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -577,7 +577,10 @@ rec {
             if path == null then
               null
             else if isList path then
-              mapPaths f path
+              warn ''
+                ${toString path} is a nested list in attribute 'paths' for symlinkJoin.
+                This is deprecated as of Nixpkgs release 26.11, and support will
+                be removed in a future nixpkgs release.'' (mapPaths f path)
             else
               f path
           );
