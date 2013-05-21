From: "Ricardo M. Correia" <rcorreia@wizy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add chrony.
Date: Tue, 21 May 2013 22:47:22 +0000
Message-ID: <550.patch.e28b51360d69@nixpkgs.nixlore.dev>
In-Reply-To: <550@nixpkgs.nixlore.dev>
References: <550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550/commits/e28b51360d695a68aad5fcb52b4dec1d461671ab
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Chrony is a pair of programs which are used to maintain the accuracy of the system clock on a computer.
---
 pkgs/tools/networking/chrony/default.nix | 23 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/tools/networking/chrony/default.nix

diff --git a/pkgs/tools/networking/chrony/default.nix b/pkgs/tools/networking/chrony/default.nix
new file mode 100644
index 000000000000..96e2ecccd0ba
--- /dev/null
+++ b/pkgs/tools/networking/chrony/default.nix
@@ -0,0 +1,23 @@
+{ stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  name = "chrony-1.27";
+  
+  src = fetchurl {
+    url = "http://download.tuxfamily.org/chrony/${name}.tar.gz";
+    sha256 = "17dfhcm5mrkg8ids0ajwscryr7fm7664kz10ygsa1ac047p3aj6l";
+  };
+  
+  meta = with stdenv.lib; {
+    description = "A pair of programs which are used to maintain the accuracy of the system clock on a computer.";
+    homepage = "http://chrony.tuxfamily.org/";
+    license = licenses.gpl2;
+    platforms = platforms.unix;
+
+    longDescription = ''
+      Chronyd is a daemon which runs in background on the system. It obtains measurements via the network of the system clock’s offset relative to time servers on other systems and adjusts the system time accordingly. For isolated systems, the user can periodically enter the correct time by hand (using Chronyc). In either case, Chronyd determines the rate at which the computer gains or loses time, and compensates for this. Chronyd implements the NTP protocol and can act as either a client or a server.
+
+      Chronyc provides a user interface to Chronyd for monitoring its performance and configuring various settings. It can do so while running on the same computer as the Chronyd instance it is controlling or a different computer.
+    '';
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d3c5f57ede45..324b15be0dcf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -581,6 +581,8 @@ let
 
   chkrootkit = callPackage ../tools/security/chkrootkit { };
 
+  chrony = callPackage ../tools/networking/chrony { };
+
   cksfv = callPackage ../tools/networking/cksfv { };
 
   ciopfs = callPackage ../tools/filesystems/ciopfs { };
