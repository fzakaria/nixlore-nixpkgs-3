From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/38] haskell-path: disable test suite to fix build with recent versions of doctest
Date: Tue, 19 Dec 2017 16:29:43 +0000
Message-ID: <32854.patch.69228083724c@nixpkgs.nixlore.dev>
In-Reply-To: <32854@nixpkgs.nixlore.dev>
References: <32854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32854/commits/69228083724cb851c3ff54333ad46de156f642c9
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 3ef274c5cc51..dc14b2157c44 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -996,5 +996,6 @@ self: super: {
 
   # doctest >=0.9 && <0.12
   genvalidity-property = doJailbreak super.genvalidity-property;
+  path = dontCheck super.path;
 
 }
