From: "Yegor Timoshenko" <yegortimoshenko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] flac123: init at 0.0.12
Date: Thu, 20 Jul 2017 13:50:44 +0000
Message-ID: <27520.patch.9a7fa62e1b1b@nixpkgs.nixlore.dev>
In-Reply-To: <27520@nixpkgs.nixlore.dev>
References: <27520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27520/commits/9a7fa62e1b1b2e0387f26805ffb99bc9c4373917
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/flac123/default.nix | 26 +++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/applications/audio/flac123/default.nix

diff --git a/pkgs/applications/audio/flac123/default.nix b/pkgs/applications/audio/flac123/default.nix
new file mode 100644
index 000000000000..0f6ad443de20
--- /dev/null
+++ b/pkgs/applications/audio/flac123/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchurl, autoconf, automake, flac, libao, libogg, popt }:
+
+stdenv.mkDerivation rec {
+  name = "flac123-${version}";
+  version = "0.0.12";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/flac-tools/${name}-release.tar.gz";
+    sha256 = "0zg4ahkg7v81za518x32wldf42g0rrvlrcqhrg9sv3li9bayyxhr";
+  };
+
+  preConfigure = ''
+    aclocal
+    autoconf
+    automake -a
+  '';
+
+  buildInputs = [ autoconf automake flac libao libogg popt ];
+
+  meta = with stdenv.lib; {
+    homepage = http://flac-tools.sourceforge.net/;
+    description = "A command-line program for playing FLAC audio files";
+    license = licenses.gpl2Plus;
+    platforms = platforms.all;
+  };
+}
