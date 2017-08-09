From: "Casey Rodarmor" <casey@rodarmor.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mpDris2: add mutagen for cover art support
Date: Wed, 09 Aug 2017 08:13:59 +0000
Message-ID: <28063.patch.fb9f3d81dda1@nixpkgs.nixlore.dev>
In-Reply-To: <28063@nixpkgs.nixlore.dev>
References: <28063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28063/commits/fb9f3d81dda1de4ccb7bc19680be907d2d193943
X-GitHub-Login: casey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/mpdris2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/audio/mpdris2/default.nix b/pkgs/tools/audio/mpdris2/default.nix
index fd9cf2bacbfa..ed3361ac244e 100644
--- a/pkgs/tools/audio/mpdris2/default.nix
+++ b/pkgs/tools/audio/mpdris2/default.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
   '';
 
   buildInputs = [ intltool autoreconfHook pythonPackages.wrapPython ];
-  propagatedBuildInputs = with pythonPackages; [ python pygtk dbus-python ];
+  propagatedBuildInputs = with pythonPackages; [ python pygtk dbus-python mutagen ];
   pythonPath = with pythonPackages; [ mpd pygtk dbus-python notify ];
   postInstall = "wrapPythonPrograms";
 
