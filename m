From: "Jean-Philippe Cugnet" <jean-philippe@cugnet.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] erlang: Enable parallel building
Date: Wed, 22 Aug 2018 21:28:43 +0000
Message-ID: <45484.patch.cd691380cc7d@nixpkgs.nixlore.dev>
In-Reply-To: <45484@nixpkgs.nixlore.dev>
References: <45484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45484/commits/cd691380cc7d670443e904aabe7150df702d353e
X-GitHub-Login: ejpcmac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/erlang/generic-builder.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
index ba0a00b30376..eb685f1d7185 100644
--- a/pkgs/development/interpreters/erlang/generic-builder.nix
+++ b/pkgs/development/interpreters/erlang/generic-builder.nix
@@ -57,6 +57,8 @@ in stdenv.mkDerivation ({
 
   debugInfo = enableDebugInfo;
 
+  enableParallelBuilding = true;
+
   # Clang 4 (rightfully) thinks signed comparisons of pointers with NULL are nonsense
   prePatch = ''
     substituteInPlace lib/wx/c_src/wxe_impl.cpp --replace 'temp > NULL' 'temp != NULL'
