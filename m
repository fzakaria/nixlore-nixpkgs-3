From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] libuv: fix tests on i686
Date: Thu, 31 Dec 2026 11:25:53 +0000
Message-ID: <609787.patch.43c2b81b0434@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/43c2b81b04345f5e38fa16cc473b715d82df3a5e
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112553.UMRlT_cOa1TXBnNtnPZ_LG_KrF6sIONrhtgW9m09k-c@z>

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
