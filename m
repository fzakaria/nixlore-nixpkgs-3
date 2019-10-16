From: "Sergei Trofimovich" <slyfox@gentoo.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] re2c: enable parallel building, enable tests
Date: Wed, 16 Oct 2019 09:19:46 +0000
Message-ID: <71221.patch.697429c98a57@nixpkgs.nixlore.dev>
In-Reply-To: <71221@nixpkgs.nixlore.dev>
References: <71221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71221/commits/697429c98a570250600868c3efa04442c01a4eb0
X-GitHub-Login: FRidh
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
