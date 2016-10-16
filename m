From: "Nick Novitski" <nicknovitski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frotz: init at 2.44
Date: Sun, 16 Oct 2016 12:48:32 +0000
Message-ID: <19595.patch.c4efce374112@nixpkgs.nixlore.dev>
In-Reply-To: <19595@nixpkgs.nixlore.dev>
References: <19595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19595/commits/c4efce37411207246f7392e7305fcfe5e846e822
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix             |  1 +
 pkgs/games/frotz/default.nix    | 25 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 3 files changed, 28 insertions(+)
 create mode 100644 pkgs/games/frotz/default.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 79f50a94a072..f587e6bf1358 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -302,6 +302,7 @@
   nfjinjing = "Jinjing Wang <nfjinjing@gmail.com>";
   nhooyr = "Anmol Sethi <anmol@aubble.com>";
   nico202 = "Nicolò Balzarotti <anothersms@gmail.com>";
+  nick = "Nick Novitski <nixpkgs@nicknovitski.com>";
   notthemessiah = "Brian Cohen <brian.cohen.88@gmail.com>";
   NikolaMandic = "Ratko Mladic <nikola@mandic.email>";
   np = "Nicolas Pouillard <np.nix@nicolaspouillard.fr>";
diff --git a/pkgs/games/frotz/default.nix b/pkgs/games/frotz/default.nix
new file mode 100644
index 000000000000..3ce19c279c28
--- /dev/null
+++ b/pkgs/games/frotz/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchFromGitHub, ncurses }:
+
+stdenv.mkDerivation rec {
+  version = "2.44";
+  name = "frotz-${version}";
+
+  src = fetchFromGitHub {
+    owner = "DavidGriffith";
+    repo = "frotz";
+    rev = version;
+    sha256 = "0gjkk4gxzqmxfdirrz2lr0bms6l9fc31vkmlywigkbdlh8wxgypp";
+  };
+
+  makeFlags = ''CC=cc PREFIX=$(out) CURSES=-lncurses'';
+
+  buildInputs = [ ncurses ];
+
+  meta = with stdenv.lib; {
+    homepage = http://frotz.sourceforge.net/;
+    description = "A z-machine interpreter for Infocom games and other interactive fiction.";
+    platforms = platforms.unix;
+    maintainers = [ maintainers.nick ];
+    license = licenses.gpl2;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cfd174106ba4..95c65abb8c3a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15461,6 +15461,8 @@ in
 
   freeorion = callPackage ../games/freeorion { };
 
+  frotz = callPackage ../games/frotz { };
+
   fsg = callPackage ../games/fsg {
     wxGTK = wxGTK28.override { unicode = false; };
   };
