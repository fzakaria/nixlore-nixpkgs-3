From: "Michael Raskin" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monotone: openssl in botan is not needed, so drop to avoid old openssl
Date: Wed, 29 Apr 2020 17:31:34 +0000
Message-ID: <86340.patch.e27493e818fc@nixpkgs.nixlore.dev>
In-Reply-To: <86340@nixpkgs.nixlore.dev>
References: <86340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86340/commits/e27493e818fc1f8b3687f81b6328e23a54c9c1fc
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4644776b2e95027eba4a7f3c4e1a9fd08a12e2f6)
---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 06d0eda337a6..3b6f1d961e85 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19437,6 +19437,7 @@ in
 
   monotone = callPackage ../applications/version-management/monotone {
     lua = lua5;
+    botan = botan.override (x: { openssl = null; });
   };
 
   inherit (ocaml-ng.ocamlPackages_4_01_0) monotoneViz;
