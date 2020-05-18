From: "Wout Mertens" <Wout.Mertens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] swapspace: v1.16.1
Date: Mon, 18 May 2020 21:47:02 +0000
Message-ID: <88093.patch.be5615a11bdf@nixpkgs.nixlore.dev>
In-Reply-To: <88093@nixpkgs.nixlore.dev>
References: <88093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88093/commits/be5615a11bdf33c324a2130877294ed6430572fb
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/swapspace/default.nix | 41 ++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/os-specific/linux/swapspace/default.nix

diff --git a/pkgs/os-specific/linux/swapspace/default.nix b/pkgs/os-specific/linux/swapspace/default.nix
new file mode 100644
index 000000000000..b42dc6401727
--- /dev/null
+++ b/pkgs/os-specific/linux/swapspace/default.nix
@@ -0,0 +1,41 @@
+{ stdenv, fetchgit, autoconf, automake, utillinux, btrfs-progs }:
+
+stdenv.mkDerivation rec {
+  version = "1.16.1";
+  name = "swapspace-${version}";
+
+  src = fetchgit {
+    url = "https://github.com/Tookmund/Swapspace.git";
+    rev = "refs/tags/v${version}";
+    sha256 = "1hbxaq05zdfhw5c8lypnl1qvh7n9ng0nawlizs9g6l77z8sn0ji8";
+    fetchSubmodules = false;
+  };
+
+  # TODO patch runcommands to include path to mkswap, swapon/off, btrfs (optional)
+  patchPhase = ''
+    sed -e 's@"mkswap"@"${utillinux}/bin/mkswap"@' \
+      -e 's@"/sbin/swapon"@"${utillinux}/bin/swapon"@' \
+      -e 's@"/sbin/swapoff"@"${utillinux}/bin/swapoff"@' \
+      -e 's@"btrfs"@"${btrfs-progs}/bin/btrfs"@' \
+      -i src/support.c src/swaps.c
+  '';
+
+  enableParallelBuilding = true;
+
+  buildInputs = [ autoconf automake ];
+
+  preConfigure = ''
+    autoreconf -i
+  '';
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/Tookmund/Swapspace/tree/v1.16.1";
+    description =
+      "Dynamically add and remove swapfiles based on memory pressure";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ wmertens ];
+    platforms = platforms.linux;
+  };
+}
