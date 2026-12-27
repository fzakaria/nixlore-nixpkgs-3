From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ldeep: fix build
Date: Sun, 27 Dec 2026 04:04:32 +0000
Message-ID: <607901.patch.981917f2c1db@nixpkgs.nixlore.dev>
In-Reply-To: <607901@nixpkgs.nixlore.dev>
References: <607901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607901/commits/981917f2c1db3a3063a6d46a465b070180118f74
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ld/ldeep/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ld/ldeep/package.nix b/pkgs/by-name/ld/ldeep/package.nix
index 6d2bb157ea6f..b89194ddda41 100644
--- a/pkgs/by-name/ld/ldeep/package.nix
+++ b/pkgs/by-name/ld/ldeep/package.nix
@@ -20,6 +20,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     "termcolor"
     "cryptography"
     "ldap3-bleeding-edge"
+    "pycryptodome"
+    "pycryptodomex"
   ];
 
   build-system = with python3.pkgs; [ pdm-backend ];
