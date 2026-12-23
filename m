From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lego: 5.10.2 -> 5.10.3
Date: Wed, 23 Dec 2026 18:55:14 +0000
Message-ID: <606575.patch.88603a4f6061@nixpkgs.nixlore.dev>
In-Reply-To: <606575@nixpkgs.nixlore.dev>
References: <606575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606575/commits/88603a4f6061dbae08eab163d83a4713e67ad0b0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lego/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/le/lego/package.nix b/pkgs/by-name/le/lego/package.nix
index 55ee1d062fe1..c2d87cacd9ff 100644
--- a/pkgs/by-name/le/lego/package.nix
+++ b/pkgs/by-name/le/lego/package.nix
@@ -7,20 +7,20 @@
 
 buildGoModule (finalAttrs: {
   pname = "lego";
-  version = "5.10.2";
+  version = "5.10.3";
 
   src = fetchFromGitHub {
     owner = "go-acme";
     repo = "lego";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KL0eTYnDIbdA+z97mSt3Lo+EUbVDsn66yWQDXHuYYgk=";
+    hash = "sha256-d5CDcDhod6bsLQ6y1uJieofykIW80Vw4C4HQTLuDwuM=";
   };
 
   postPatch = ''
     patchShebangs cmd/internal/hook/testdata/*.sh
   '';
 
-  vendorHash = "sha256-UdFPKwRd5nBJ8TS3EnDdPA6YGhHdAFznUyAcxgc5NUc=";
+  vendorHash = "sha256-evPAUP/xSxXF7lQjCI6JboYGyA+bNVqcARdnrkwUX1g=";
 
   subPackages = [ "." ];
 
