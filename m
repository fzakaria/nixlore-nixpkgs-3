From: "Samuel W. Flint" <swflint@flintfam.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] x11idle: update description and longDescription
Date: Sun, 02 Jul 2017 19:50:32 +0000
Message-ID: <27062.patch.99de2fe45664@nixpkgs.nixlore.dev>
In-Reply-To: <27062@nixpkgs.nixlore.dev>
References: <27062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27062/commits/99de2fe4566401aafff4f17d1f8359acff4485fc
X-GitHub-Login: swflint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/x11idle/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/x11idle/default.nix b/pkgs/tools/misc/x11idle/default.nix
index 1d11730a8aae..014b966b436c 100644
--- a/pkgs/tools/misc/x11idle/default.nix
+++ b/pkgs/tools/misc/x11idle/default.nix
@@ -8,7 +8,10 @@ stdenv.mkDerivation { name = "x11idle";
       unpackPhase = ":";
       buildInputs = [ xlibs.libXScrnSaver xlibs.libX11 ];
       meta = {
-           description = "Gather the current idle time from X11.";
+           description = "Compute consecutive idle time for current X11 session with millisecond resolution";
+           longDescription = ''
+             Idle time passes when the user does not act, i.e. when the user doesn't move the mouse or use the keyboard.
+           '';
            homepage = "http://orgmode.org/";
            license = stdenv.lib.licenses.free;
            platforms = stdenv.lib.platforms.linux;
