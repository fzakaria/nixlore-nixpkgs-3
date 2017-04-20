From: "John Ericson" <Ericson2314@Yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] WIP libffi: Fix for darwin cross
Date: Thu, 20 Apr 2017 00:51:00 +0000
Message-ID: <25047.patch.fc2601708986@nixpkgs.nixlore.dev>
In-Reply-To: <25047@nixpkgs.nixlore.dev>
References: <25047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25047/commits/fc2601708986f317ea72139327426ae3fe97d250
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libffi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libffi/default.nix b/pkgs/development/libraries/libffi/default.nix
index ca149bd3db35..e7d30685e7ae 100644
--- a/pkgs/development/libraries/libffi/default.nix
+++ b/pkgs/development/libraries/libffi/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
   configureFlags = [
     "--with-gcc-arch=generic" # no detection of -march= or -mtune=
     "--enable-pax_emutramp"
-  ];
+  ] ++ stdenv.lib.optional (stdenv.isDarwin && buildPlatform != hostPlatform) "CC=${hostPlatform.config}-cc";
 
   inherit doCheck;
 
