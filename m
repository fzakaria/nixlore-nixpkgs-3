From: "Varun Patro" <varun.kumar.patro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Create default.nix
Date: Mon, 05 Feb 2018 16:38:01 +0000
Message-ID: <34630.patch.6626349a036e@nixpkgs.nixlore.dev>
In-Reply-To: <34630@nixpkgs.nixlore.dev>
References: <34630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34630/commits/6626349a036ee7a1b0170ba665dd18fc1ad75228
X-GitHub-Login: varunpatro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/lsusb/default.nix | 27 +++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/os-specific/darwin/lsusb/default.nix

diff --git a/pkgs/os-specific/darwin/lsusb/default.nix b/pkgs/os-specific/darwin/lsusb/default.nix
new file mode 100644
index 000000000000..5d05c1c90846
--- /dev/null
+++ b/pkgs/os-specific/darwin/lsusb/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  version = "1.0";
+  name = "lsusb-${version}";
+
+  src = fetchFromGitHub {
+    owner = "jlhonora";
+    repo = "lsusb";
+    rev = "8a6bd7084a55a58ade6584af5075c1db16afadd1";
+    sha256 = "0p8pkcgvsx44dd56wgipa8pzi3298qk9h4rl9pwsw1939hjx6h0g";
+  };
+
+  installPhase = ''
+    mkdir -p $out/bin
+    mkdir -p $out/share/man/man8
+    install -m 0755 lsusb $out/bin
+    install -m 0444 man/lsusb.8 $out/share/man/man8
+  '';
+
+  meta = {
+    homepage = https://github.com/jlhonora/lsusb;
+    description = "lsusb command for Mac OS X";
+    platforms = stdenv.lib.platforms.darwin;
+    license = stdenv.lib.licenses.mit;
+  };
+}
