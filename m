From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] libuv: fix tests on i686
Date: Sun, 25 Oct 2026 06:38:03 +0000
Message-ID: <578642.patch.242b093b910f@nixpkgs.nixlore.dev>
In-Reply-To: <578642@nixpkgs.nixlore.dev>
References: <578642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578642/commits/242b093b910fe1ea875deb4ff42ebd250a88a23e
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261025063803.LdqkujgvXtPeaB637G8Q9acPolQCRtNsO3UzePbEslM@z>

---
 pkgs/by-name/li/libuv/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/li/libuv/package.nix b/pkgs/by-name/li/libuv/package.nix
index a9d8263b427e..ae8ccba7893d 100644
--- a/pkgs/by-name/li/libuv/package.nix
+++ b/pkgs/by-name/li/libuv/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  fetchpatch,
   autoconf,
   automake,
   darwin,
@@ -34,6 +35,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-AC1LS6PfieP8IjGhoIwm0WcLNIsUgULyP7V4HuvSqbg=";
   };
 
+  patches = [
+    # fix tests on i686
+    (fetchpatch {
+      url = "https://github.com/ptlomholt/libuv/commit/ae6475b807818a35d88ff09ad0a949489415d222.diff";
+      hash = "sha256-GepQjdILmTE42htyxCqbwutvgvTLSEGm7DNve4ENh9I=";
+    })
+  ];
+
   outputs = [
     "out"
     "dev"
