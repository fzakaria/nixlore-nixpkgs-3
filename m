From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ponyc: fix linking on non-x86_64 systems
Date: Mon, 14 Dec 2026 23:27:13 +0000
Message-ID: <602558.patch.af21117ba573@nixpkgs.nixlore.dev>
In-Reply-To: <602558@nixpkgs.nixlore.dev>
References: <602558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602558/commits/af21117ba5730f52d4268ff805743731cc62aed2
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/build/source/build/libs/lib64/libgtest.a(gtest-all.cc.o): in function `testing::internal::StackLowerThanAddress(void const*, bool*)':
gtest-all.cc:(.text+0x18): relocation truncated to fit: R_AARCH64_LD64_GOTPAGE_LO15 against symbol `__stack_chk_guard@@GLIBC_2.17' defined in .data.rel.ro section in /nix/store/amkplj84nzrafnrxdczmffbk89pw8h8r-glibc-2.44-79/lib/ld-linux-aarch64.so.1
/nix/store/02i8fyv4bvj9w8m6lh5qqwxi2zg3n5lf-binutils-2.46/bin/ld.bfd: gtest-all.cc:(.text+0x18): warning: too many GOT entries for -fpic, please recompile with -fPIC
/nix/store/02i8fyv4bvj9w8m6lh5qqwxi2zg3n5lf-binutils-2.46/bin/ld.bfd: final link failed
collect2: error: ld returned 1 exit status
---
 pkgs/by-name/po/ponyc/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/po/ponyc/package.nix b/pkgs/by-name/po/ponyc/package.nix
index d505ed22a9a8..c3dfb23ac22f 100644
--- a/pkgs/by-name/po/ponyc/package.nix
+++ b/pkgs/by-name/po/ponyc/package.nix
@@ -144,6 +144,11 @@ stdenv.mkDerivation (finalAttrs: {
       export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -DPONY_NIX_LINK_LIBDIRS=\"${lib.getLib pcre2}/lib:${lib.getLib openssl}/lib\""
     '';
 
+  cmakeFlags = lib.optionals (!stdenv.hostPlatform.isx86_64) [
+    # otherwise fails to link due to too many GOT entries
+    (lib.cmakeFeature "PONY_PIC_FLAG" "-fPIC")
+  ];
+
   # Upstream drives the build through CMakePresets (which fix the binaryDir and
   # compiler), so we bypass the cmake setup hook's configurePhase and invoke the
   # presets directly rather than fight its flags.
