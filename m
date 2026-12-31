From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] musl: add patch for OVE-20261229-0001
Date: Thu, 31 Dec 2026 03:59:59 +0000
Message-ID: <609704.patch.b430c15bed8c@nixpkgs.nixlore.dev>
In-Reply-To: <609704@nixpkgs.nixlore.dev>
References: <609704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609704/commits/b430c15bed8c49edb7971c25db04f892eabca1ef
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.openwall.com/lists/musl/2026/12/30/1
---
 pkgs/by-name/mu/musl/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/mu/musl/package.nix b/pkgs/by-name/mu/musl/package.nix
index 456156c8cce5..ee47aebae07d 100644
--- a/pkgs/by-name/mu/musl/package.nix
+++ b/pkgs/by-name/mu/musl/package.nix
@@ -99,6 +99,11 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://www.openwall.com/lists/musl/2026/10/21/1/1";
       hash = "sha256-DPAJCrQz6PntCK4DoMk6/1V8HT40cmD2KmGhAoH1Mzs=";
     })
+    (fetchurl {
+        name = "OVE-20261229-0001.patch";
+        url = "https://www.openwall.com/lists/musl/2026/12/30/1/1";
+        hash = "sha256-9EvT/Z/NRl3ZBytKZi0ZAdmjJcAqqB240VMtI5bDsgQ=";
+      })
   ];
 
   env = {
