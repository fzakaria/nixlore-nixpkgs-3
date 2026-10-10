From: "Greg Burd" <greg@burd.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libumem: init at 4.1.0
Date: Sat, 10 Oct 2026 02:59:43 +0000
Message-ID: <572332.patch.16fc8d89b65a@nixpkgs.nixlore.dev>
In-Reply-To: <572332@nixpkgs.nixlore.dev>
References: <572332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572332/commits/16fc8d89b65a710b11f9f28d8bb8e0a0cf61cd96
X-GitHub-Login: gburd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261010025943.iN0ZCxzjVYJMVDHaSHCFcIBivoxMi-dtsA3cHeIOHJw@z>

libumem is the userspace slab allocator first shipped in Solaris 9 and
now the default allocator on Solaris and illumos, ported to Linux,
Windows and BSD-family systems.

Beyond the allocator it provides debugging facilities selected through
the UMEM_DEBUG environment variable -- an audit trail of allocation
stacks, redzones, guard pages -- plus the umem(1) runtime introspection
tool, umemctl, umem_dump_reader, and GDB and LLDB command modules. It can
be linked against directly or preloaded as libumem_malloc.so.

Notes on the derivation:

- The tarball has no generated configure, so preConfigure runs
  ./autogen.sh; autoconf/automake/libtool are build inputs for that.
- postInstall removes the libtool archives, per nixpkgs convention; the
  installed pkg-config file is the supported interface.
- doCheck is false. The suite hangs under the Nix sandbox while being
  green when run directly (8/8), and the hang has not been root-caused,
  so enabling it would wedge the build rather than catch anything. A
  successful build here is a compile result, not a correctness result.

Also adds a maintainer entry for gburd.
---
 maintainers/maintainer-list.nix     |  6 +++
 pkgs/by-name/li/libumem/package.nix | 71 +++++++++++++++++++++++++++++
 2 files changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/li/libumem/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a551785131c0..e8fa211e4087 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10283,6 +10283,12 @@
     githubId = 37017396;
     name = "gbtb";
   };
+  gburd = {
+    email = "greg@burd.me";
+    github = "gburd";
+    githubId = 6928;
+    name = "Greg Burd";
+  };
   gcleroux = {
     email = "guillaume@cleroux.dev";
     github = "gcleroux";
diff --git a/pkgs/by-name/li/libumem/package.nix b/pkgs/by-name/li/libumem/package.nix
new file mode 100644
index 000000000000..1765ef375f43
--- /dev/null
+++ b/pkgs/by-name/li/libumem/package.nix
@@ -0,0 +1,71 @@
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
+  version = "4.1.0";
+
+  src = fetchzip {
+    url = "https://codeberg.org/gregburd/libumem/archive/v${finalAttrs.version}.tar.gz";
+    hash = "sha256-KJMbA7HNuXhvtgmaMuZSXLf8wqarWHrlUlsSb+FzOLw=";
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
+  # Drop the libtool archives: nixpkgs convention, and nothing consumes them
+  # (the pkg-config file is the supported interface).
+  postInstall = ''
+    rm -f "$out"/lib/*.la
+  '';
+
+  # The test suite hangs under the Nix sandbox. It is green when run directly
+  # (8/8), so the hang is specific to the sandboxed environment and has not
+  # been root-caused upstream; leaving doCheck on would wedge the build.
+  doCheck = false;
+
+  meta = {
+    description = "Userspace slab memory allocator from Solaris/illumos";
+    longDescription = ''
+      libumem is the userspace slab allocator first shipped in Solaris 9 and
+      now the default allocator on Solaris and illumos, ported to Linux,
+      Windows and BSD-family systems. Besides the allocator itself it provides
+      debugging facilities for leaks, double frees, buffer overruns and
+      use-after-free: an audit trail of allocation stacks, redzone and guard
+      page modes selected through the UMEM_DEBUG environment variable, the
+      umem(1) runtime introspection tool, and GDB and LLDB command modules.
+
+      It can be used either by linking against it or by preloading
+      libumem_malloc.so.
+    '';
+    homepage = "https://codeberg.org/gregburd/libumem";
+    license = lib.licenses.cddl;
+    maintainers = with lib.maintainers; [ gburd ];
+    platforms = lib.platforms.unix;
+  };
+
+  passthru.updateScript = nix-update-script { };
+})
