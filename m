From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] libcap_ng: fix tests on 32-bit
Date: Thu, 31 Dec 2026 11:25:56 +0000
Message-ID: <609787.patch.03afd8e3df5e@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/03afd8e3df5e0a8405076e20fa4b031a412e16ac
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112556.fgw_tHsupOcEZF-ywop-eG30hS_wPX3ksDJBfuQDZn4@z>

---
 pkgs/by-name/li/libcap_ng/fix-32bit.patch | 48 +++++++++++++++++++++++
 pkgs/by-name/li/libcap_ng/package.nix     |  6 +++
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/li/libcap_ng/fix-32bit.patch

diff --git a/pkgs/by-name/li/libcap_ng/fix-32bit.patch b/pkgs/by-name/li/libcap_ng/fix-32bit.patch
new file mode 100644
index 000000000000..9338d24cd493
--- /dev/null
+++ b/pkgs/by-name/li/libcap_ng/fix-32bit.patch
@@ -0,0 +1,48 @@
+diff --git a/utils/netcap-advanced.c b/utils/netcap-advanced.c
+index 9cf3eab..6694d99 100644
+--- a/utils/netcap-advanced.c
++++ b/utils/netcap-advanced.c
+@@ -2045,14 +2045,17 @@ static int parse_u32_hex_or_dec(const char *s, unsigned int *out)
+ 		base = 16;
+ 	if (base == 10 && strlen(s) > 3 && s[0] == '0')
+ 		base = 16;
++	errno = 0;
+ 	v = strtoul(s, &end, base);
+ 	if (end == s || *end)
+ 		return -1;
+ 	/*
+ 	 * The caller stores CIDs, ports, and similar procfs fields in u32s.
+ 	 * Reject oversized text values so they cannot wrap into a false match.
++	 * On 32-bit systems strtoul saturates at UINT_MAX on overflow, so
++	 * the value alone cannot distinguish overflow from a valid maximum.
+ 	 */
+-	if (v > UINT_MAX)
++	if (errno == ERANGE || v > UINT_MAX)
+ 		return -1;
+ 	*out = (unsigned int)v;
+ 	return 0;
+diff --git a/utils/test/netcap_advanced_test.c b/utils/test/netcap_advanced_test.c
+index 8a51dff..e5a2fc2 100644
+--- a/utils/test/netcap_advanced_test.c
++++ b/utils/test/netcap_advanced_test.c
+@@ -690,9 +690,19 @@ static void test_vsock_table(void)
+ 	if (parse_u32_hex_or_dec("1024", &v) || v != 1024 ||
+ 	    parse_u32_hex_or_dec("0x1F", &v) || v != 31 ||
+ 	    parse_u32_hex_or_dec("0A", &v) || v != 10 ||
++	    parse_u32_hex_or_dec("0", &v) || v != 0 ||
++	    parse_u32_hex_or_dec("4294967295", &v) || v != UINT_MAX ||
++	    parse_u32_hex_or_dec("0xFFFFFFFF", &v) || v != UINT_MAX ||
+ 	    !parse_u32_hex_or_dec("", &v) || !parse_u32_hex_or_dec("12z", &v) ||
+-	    !parse_u32_hex_or_dec("0x100000000", &v))
++	    !parse_u32_hex_or_dec("0x100000000", &v) ||
++	    !parse_u32_hex_or_dec("4294967296", &v) ||
++	    !parse_u32_hex_or_dec("18446744073709551616", &v) ||
++	    !parse_u32_hex_or_dec("0x10000000000000000", &v))
+ 		fail("VSOCK numeric tokens were misparsed");
++	/* An earlier overflow must not cause a valid maximum value to fail. */
++	errno = ERANGE;
++	if (parse_u32_hex_or_dec("4294967295", &v) || v != UINT_MAX)
++		fail("VSOCK numeric parsing did not recover after overflow");
+ 
+ 	write_fixture(path, "Num Local Remote Type St Inode\n"
+ 		      "0 3:1024 0:0 1 0A 6001\n"
diff --git a/pkgs/by-name/li/libcap_ng/package.nix b/pkgs/by-name/li/libcap_ng/package.nix
index cd838ab086b5..b322c4b79dcd 100644
--- a/pkgs/by-name/li/libcap_ng/package.nix
+++ b/pkgs/by-name/li/libcap_ng/package.nix
@@ -23,6 +23,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-qBrMt3rVquFt+qCRbTSYLDqSkYVDlz3Z/4EKLbYMaUg=";
   };
 
+  patches = [
+    # fix build on 32-bit
+    # backport vendored from https://github.com/stevegrubb/libcap-ng/commit/1ae238f4d5826980b89b8a061068ac99e5aca263
+    ./fix-32bit.patch
+  ];
+
   # NEWS needs to exist or else the build fails
   postPatch = ''
     touch NEWS
