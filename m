From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] uptimed: autoreconfHook belongs to nativeBuildInputs
Date: Wed, 01 Mar 2017 01:43:01 +0000
Message-ID: <23316.patch.f8f068af1017@nixpkgs.nixlore.dev>
In-Reply-To: <23316@nixpkgs.nixlore.dev>
References: <23316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23316/commits/f8f068af1017a87a183c76f4707c7e9936515367
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/uptimed/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/system/uptimed/default.nix b/pkgs/tools/system/uptimed/default.nix
index 456f897332b9..58e194d38b94 100644
--- a/pkgs/tools/system/uptimed/default.nix
+++ b/pkgs/tools/system/uptimed/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
     owner = "rpodgorny";
   };
 
-  buildInputs = [ autoreconfHook ];
+  nativeBuildInputs = [ autoreconfHook ];
   patches = [ ./no-var-spool-install.patch ];
 
   meta = with stdenv.lib; {
