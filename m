From: "Andrew J. Hesford" <ajh@sideband.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pam_gnupg: refactor configure phase
Date: Mon, 06 Jan 2020 03:06:23 +0000
Message-ID: <77002.patch.796a6d6cf0a6@nixpkgs.nixlore.dev>
In-Reply-To: <77002@nixpkgs.nixlore.dev>
References: <77002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77002/commits/796a6d6cf0a66d32097fd9a45aa6d6ac7fdec63b
X-GitHub-Login: ahesford
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/pam_gnupg/default.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/os-specific/linux/pam_gnupg/default.nix b/pkgs/os-specific/linux/pam_gnupg/default.nix
index 229ccbf1ffc1..1b42a6250d0d 100644
--- a/pkgs/os-specific/linux/pam_gnupg/default.nix
+++ b/pkgs/os-specific/linux/pam_gnupg/default.nix
@@ -13,13 +13,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ autoreconfHook ];
   buildInputs = [ gnupg pam ];
 
-  preAutoreconf = ''
-    mkdir m4
-  '';
-
-  configurePhase = ''
-    ./configure --prefix=$out --with-moduledir=$out/lib/security
-  '';
+  configureFlags = [ "--with-moduledir=$\{out\}/lib/security" ];
 
   meta = with stdenv.lib; {
     description = "A PAM plugin to preset GPG passphrases on login";
