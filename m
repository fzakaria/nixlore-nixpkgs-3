From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnuradio-osmosdr: 0.1.4->0.1.5-git
Date: Sun, 14 Jan 2018 06:13:02 +0000
Message-ID: <33850.patch.59eaacf34af7@nixpkgs.nixlore.dev>
In-Reply-To: <33850@nixpkgs.nixlore.dev>
References: <33850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33850/commits/59eaacf34af70afcb8534f9d4406c5863424119d
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/gnuradio-osmosdr/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/gnuradio-osmosdr/default.nix b/pkgs/applications/misc/gnuradio-osmosdr/default.nix
index 355ca0e95449..b6e7bf89302f 100644
--- a/pkgs/applications/misc/gnuradio-osmosdr/default.nix
+++ b/pkgs/applications/misc/gnuradio-osmosdr/default.nix
@@ -7,12 +7,12 @@ assert pythonSupport -> python != null && swig != null;
 
 stdenv.mkDerivation rec {
   name = "gnuradio-osmosdr-${version}";
-  version = "0.1.4";
+  version = "0.1.5-git";
 
   src = fetchgit {
     url = "git://git.osmocom.org/gr-osmosdr";
-    rev = "refs/tags/v${version}";
-    sha256 = "0vyzr4fhkblf2v3d7m0ch5hws4c493jw3ydl4y6b2dfbfzchhsz8";
+    rev = "c653754dde5e2cf682965e939cc016fbddbd45e4";
+    sha256 = "05na9bbcv3sd533p5q57x40jq5ypknrzr89y8kxrjq7w3xlyk6qd";
   };
 
   nativeBuildInputs = [ pkgconfig ];
