From: "Andraz Brodnik" <brodul@brodul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add the beep-1.3.
Date: Sat, 25 Jan 2014 09:41:29 +0000
Message-ID: <1585.patch.0121ee33d813@nixpkgs.nixlore.dev>
In-Reply-To: <1585@nixpkgs.nixlore.dev>
References: <1585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1585/commits/0121ee33d8134b849c4353984c8046e3550e6693
X-GitHub-Login: brodul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/beep/default.nix | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 pkgs/misc/beep/default.nix

diff --git a/pkgs/misc/beep/default.nix b/pkgs/misc/beep/default.nix
new file mode 100644
index 000000000000..8f0830be1862
--- /dev/null
+++ b/pkgs/misc/beep/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchurl }:
+
+# this package is working only as root
+# in order to work as a non privileged user you would need to suid the bin
+
+stdenv.mkDerivation {
+  name = "beep-1.3";
+  src = fetchurl {
+    url = http://www.johnath.com/beep/beep-1.3.tar.gz;
+    md5 = "49c340ceb95dbda3f97b2daafac7892a";
+  };
+
+  makeFlags = "INSTALL_DIR=\${out}/bin/ MAN_DIR=\${out}/man/man1/";
+
+  preInstall = ''
+    mkdir -p $out/bin
+    mkdir -p $out/man/man1
+  '';
+  meta = {
+    description = "The advanced PC speaker beeper";
+    homepage = http://www.johnath.com/beep/;
+    license = "GPLv2";
+  };
+}
