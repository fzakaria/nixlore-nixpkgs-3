From: "Patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php/buildPecl: fix loading of extension dependencies
Date: Fri, 01 Jan 2027 15:08:09 +0000
Message-ID: <610186.patch.0ce16609176a@nixpkgs.nixlore.dev>
In-Reply-To: <610186@nixpkgs.nixlore.dev>
References: <610186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610186/commits/0ce16609176a048905dedd8e373fade28b455a04
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/php/build-pecl.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/php/build-pecl.nix b/pkgs/build-support/php/build-pecl.nix
index eaaf2b109fcf..d36ee0565a11 100644
--- a/pkgs/build-support/php/build-pecl.nix
+++ b/pkgs/build-support/php/build-pecl.nix
@@ -75,6 +75,8 @@ lib.extendMkDerivation {
       '';
 
       passthru = passthru // {
+        inherit internalDeps peclDeps;
+
         # These flags were introduced for `nix-update` so that it can update
         # PHP extensions correctly.
         # See the corresponding PR: https://github.com/Mic92/nix-update/pull/123
