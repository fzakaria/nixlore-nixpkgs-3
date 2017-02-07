From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] slock: export setuid passthru
Date: Tue, 07 Feb 2017 20:03:17 +0000
Message-ID: <22532.patch.a0041df2d35e@nixpkgs.nixlore.dev>
In-Reply-To: <22532@nixpkgs.nixlore.dev>
References: <22532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22532/commits/a0041df2d35e7553bc5bec32d5a2fe107e0b8a98
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/screensavers/slock/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/misc/screensavers/slock/default.nix b/pkgs/misc/screensavers/slock/default.nix
index 2f20943981a5..f663d982bfc9 100644
--- a/pkgs/misc/screensavers/slock/default.nix
+++ b/pkgs/misc/screensavers/slock/default.nix
@@ -7,6 +7,13 @@ stdenv.mkDerivation rec {
   };
   buildInputs = [ xproto libX11 libXext libXrandr ];
   installFlags = "DESTDIR=\${out} PREFIX=";
+
+  passthru = {
+    setuid = [
+      { program = "slock"; }
+    ];
+  };
+
   meta = with stdenv.lib; {
     homepage = http://tools.suckless.org/slock;
     description = "Simple X display locker";
