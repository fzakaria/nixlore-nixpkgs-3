From: "Sergei Trofimovich" <slyfox@gentoo.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] re2c: enable parallel building, enable tests
Date: Thu, 10 Oct 2019 23:19:57 +0000
Message-ID: <70946.patch.f9fdd1d6c874@nixpkgs.nixlore.dev>
In-Reply-To: <70946@nixpkgs.nixlore.dev>
References: <70946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70946/commits/f9fdd1d6c874e45604fd16a150533ecb08101f09
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Parallel builds speed up building considerably.
Tests don't add much of an overhead.

Signed-off-by: Sergei Trofimovich <slyfox@gentoo.org>
---
 pkgs/development/tools/parsing/re2c/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/tools/parsing/re2c/default.nix b/pkgs/development/tools/parsing/re2c/default.nix
index e48cd29b2899..dddd407d0da2 100644
--- a/pkgs/development/tools/parsing/re2c/default.nix
+++ b/pkgs/development/tools/parsing/re2c/default.nix
@@ -13,6 +13,9 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ autoreconfHook ];
 
+  doCheck = true;
+  enableParallelBuilding = true;
+
   preCheck = ''
     patchShebangs run_tests.sh
   '';
