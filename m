From: "Michael Raskin" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monotone: openssl in botan is not needed, so drop to avoid old openssl
Date: Wed, 29 Apr 2020 17:27:59 +0000
Message-ID: <86339.patch.a4d6599765e0@nixpkgs.nixlore.dev>
In-Reply-To: <86339@nixpkgs.nixlore.dev>
References: <86339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86339/commits/a4d6599765e0be9bda355ca7367337ca881dd187
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4644776b2e95027eba4a7f3c4e1a9fd08a12e2f6)
---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 261491beeeae..6718868b59a2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20354,6 +20354,7 @@ in
 
   monotone = callPackage ../applications/version-management/monotone {
     lua = lua5;
+    botan = botan.override (x: { openssl = null; });
   };
 
   monotoneViz = callPackage ../applications/version-management/monotone-viz {
