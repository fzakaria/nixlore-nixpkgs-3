From: "Thomas Bereknyei" <tomberek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Remove hostname checking to allow more options than are built in.
Date: Sat, 28 Dec 2013 21:23:23 +0000
Message-ID: <1417.patch.b8659b905d83@nixpkgs.nixlore.dev>
In-Reply-To: <1417@nixpkgs.nixlore.dev>
References: <1417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1417/commits/b8659b905d836193b652b0f9c84b08f0c1870782
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/shellinabox/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/shellinabox/default.nix b/pkgs/servers/shellinabox/default.nix
index 49d7810a3c20..b60a7183a002 100644
--- a/pkgs/servers/shellinabox/default.nix
+++ b/pkgs/servers/shellinabox/default.nix
@@ -9,9 +9,10 @@ stdenv.mkDerivation {
   };
   buildInputs = [pam openssl openssh];
 
-  # Disable GSSAPIAuthentication errors as well as correct hardcoded path. Take /usr/games's place. 
+  # Disable GSSAPIAuthentication errors as well as correct hardcoded path. Take /usr/games's place. Also remove 'invalid hostname' checking to allow non-standard ports and other options.
   preConfigure = ''
     substituteInPlace ./shellinabox/service.c --replace "-oGSSAPIAuthentication=no" ""
+    substituteInPlace ./shellinabox/service.c --replace "for (char *h = host; *h; h++) {" "for (char *h = host; *h == 0; h++) {"
     substituteInPlace ./shellinabox/launcher.c --replace "/usr/games" "${openssh}/bin"
     '';
   meta = {
