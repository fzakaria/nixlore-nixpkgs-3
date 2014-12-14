From: "Pavan Rikhi" <pavan.rikhi+agit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add the Wyrd Front-End for Remind
Date: Sun, 14 Dec 2014 01:33:38 +0000
Message-ID: <5324.patch.62b98c458d35@nixpkgs.nixlore.dev>
In-Reply-To: <5324@nixpkgs.nixlore.dev>
References: <5324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5324/commits/62b98c458d35549a169074fee9b9c3c50bf1a5c4
X-GitHub-Login: prikhi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/wyrd/default.nix | 31 +++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/tools/misc/wyrd/default.nix

diff --git a/pkgs/tools/misc/wyrd/default.nix b/pkgs/tools/misc/wyrd/default.nix
new file mode 100644
index 000000000000..d76e393aaaa7
--- /dev/null
+++ b/pkgs/tools/misc/wyrd/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, fetchurl, ocaml, ncurses, remind }:
+
+stdenv.mkDerivation rec {
+  version = "1.4.6";
+  name = "wyrd-${version}";
+
+  src = fetchurl {
+    url = "http://pessimization.com/software/wyrd/wyrd-${version}.tar.gz";
+    sha256 = "0zlrg602q781q8dij62lwdprpfliyy9j1rqfqcz8p2wgndpivddj";
+  };
+
+  buildInputs = [ ocaml ncurses remind ];
+
+  preferLocalBuild = true;
+
+  meta = with stdenv.lib; {
+    description = "A text-based front-end to Remind";
+    longDescription = ''
+      Wyrd is a text-based front-end to Remind, a sophisticated
+      calendar and alarm program. Remind's power lies in its
+      programmability, and Wyrd does not hide this capability behind
+      flashy GUI dialogs. Rather, Wyrd is designed to make you more
+      efficient at editing your reminder files directly.
+    '';
+    homepage = http://pessimization.com/software/wyrd/;
+    downloadPage = http://pessimization.com/software/wyrd/;
+    license = licenses.gpl2;
+    maintainers = [ maintainers.prikhi ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8d069eee7090..99f9e7ef3194 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2803,6 +2803,8 @@ let
 
   wv2 = callPackage ../tools/misc/wv2 { };
 
+  wyrd = callPackage ../tools/misc/wyrd { };
+
   x86info = callPackage ../os-specific/linux/x86info { };
 
   x11_ssh_askpass = callPackage ../tools/networking/x11-ssh-askpass { };
