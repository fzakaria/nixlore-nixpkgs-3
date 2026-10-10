From: "Greg Burd" <greg@burd.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libumem: init at 4.4.3
Date: Sat, 10 Oct 2026 02:59:44 +0000
Message-ID: <572332.patch.df8f9b36a266@nixpkgs.nixlore.dev>
In-Reply-To: <572332@nixpkgs.nixlore.dev>
References: <572332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572332/commits/df8f9b36a2663432c8941b27e1229d975763cc43
X-GitHub-Login: gburd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (Claude Opus 5, Claude Opus 5.5)
---
 pkgs/by-name/li/libumem/package.nix | 57 +++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/li/libumem/package.nix

diff --git a/pkgs/by-name/li/libumem/package.nix b/pkgs/by-name/li/libumem/package.nix
new file mode 100644
index 000000000000..1e87aebedcd4
--- /dev/null
+++ b/pkgs/by-name/li/libumem/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  autoconf,
+  automake,
+  libtool,
+  pkg-config,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libumem";
+  version = "4.4.3";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchzip {
+    url = "https://codeberg.org/gregburd/libumem/archive/v${finalAttrs.version}.tar.gz";
+    hash = "sha256-ZljmygvwmB50e4GMQPW72C8x2MUT1fli8Py+OBYK7Pk=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  nativeBuildInputs = [
+    autoconf
+    automake
+    libtool
+    pkg-config
+  ];
+
+  preConfigure = ''
+    ./autogen.sh
+  '';
+
+  enableParallelBuilding = true;
+
+  postInstall = ''
+    rm -f "$out"/lib/*.la
+  '';
+
+  doCheck = true;
+
+  meta = {
+    description = "Userspace slab memory allocator from Solaris/illumos";
+    homepage = "https://codeberg.org/gregburd/libumem";
+    license = lib.licenses.cddl;
+    maintainers = with lib.maintainers; [ gburd ];
+    platforms = lib.platforms.unix;
+  };
+
+  passthru.updateScript = nix-update-script { };
+})
