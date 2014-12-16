From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Printrun: Update to printrun-20140801, add dependencies. 3D view works now.
Date: Tue, 16 Dec 2014 21:00:53 +0000
Message-ID: <5359.patch.f484009e45d1@nixpkgs.nixlore.dev>
In-Reply-To: <5359@nixpkgs.nixlore.dev>
References: <5359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5359/commits/f484009e45d1ca4c24cbedaf83c35ff4bb221029
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/printrun/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/printrun/default.nix b/pkgs/applications/misc/printrun/default.nix
index dc258d653280..d6a0bfcd1205 100644
--- a/pkgs/applications/misc/printrun/default.nix
+++ b/pkgs/applications/misc/printrun/default.nix
@@ -7,11 +7,12 @@ py.buildPythonPackage rec {
 
   src = fetchgit {
     url = "https://github.com/kliment/Printrun";
-    rev = "0a7f2335d0c02c3cc283200867b41f8b337b1387";
-    sha256 = "1zvh5ih89isv51sraljm29z9k00srrdnklwkyp27ymxzlbcwq6gv";
+    rev = "2299962bb338d3f4335b97211ee609ebaea008f7"; # printrun-20140801
+    sha256 = "19nay7xclm36x56hpm87gw4ca6rnygpqaw5ypbmrz0hyxx140abj";
   };
 
-  propagatedBuildInputs = [ py.wxPython py.pyserial py.dbus py.psutil ];
+  propagatedBuildInputs = with py; [ wxPython30 pyserial dbus psutil
+    numpy pyopengl pyglet cython ];
 
   doCheck = false;
 
