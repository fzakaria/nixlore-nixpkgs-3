From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] recoll: 1.24.5 -> 1.25.22
Date: Sun, 15 Sep 2019 08:16:02 +0000
Message-ID: <68831.patch.87d2445502c4@nixpkgs.nixlore.dev>
In-Reply-To: <68831@nixpkgs.nixlore.dev>
References: <68831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68831/commits/87d2445502c49e42a8d86fb6760fc7b5030cf7bb
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/search/recoll/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/search/recoll/default.nix b/pkgs/applications/search/recoll/default.nix
index 06f3733c8f79..62308dcb93df 100644
--- a/pkgs/applications/search/recoll/default.nix
+++ b/pkgs/applications/search/recoll/default.nix
@@ -8,19 +8,19 @@
 assert stdenv.hostPlatform.system != "powerpc-linux";
 
 stdenv.mkDerivation rec {
-  ver = "1.24.5";
-  name = "recoll-${ver}";
+  pname = "recoll";
+  version = "1.25.22";
 
   src = fetchurl {
-    url = "https://www.lesbonscomptes.com/recoll/${name}.tar.gz";
-    sha256 = "10m3a0ghnyipjcxapszlr8adyy2yaaxx4vgrkxrfmz13814z89cv";
+    url = "https://www.lesbonscomptes.com/recoll/${pname}-${version}.tar.gz";
+    sha256 = "1g05m4nfa0hyx0nzf3cl7g8c33y5z78fry3xhhic40xaa94i23ah";
   };
 
-  configureFlags = [ "--enable-recollq" ]
+  configureFlags = [ "--enable-recollq" "--disable-python-module" "--disable-python-chm" ]
     ++ lib.optionals (!withGui) [ "--disable-qtgui" "--disable-x11mon" ]
     ++ (if stdenv.isLinux then [ "--with-inotify" ] else [ "--without-inotify" ]);
 
-  buildInputs = [ xapian file python bison zlib ]
+  buildInputs = [ xapian file python bison zlib libxslt ]
     ++ lib.optional withGui qt4
     ++ lib.optional stdenv.isDarwin libiconv;
 
