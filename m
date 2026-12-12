From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] leancrypto: avoid rebuild on non-darwin for now
Date: Sat, 12 Dec 2026 15:20:41 +0000
Message-ID: <601400.patch.e541edf33545@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/e541edf3354540276f13814cb2bb9e33c1f1cbaf
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152041.e3hLmD2taUUNaZsf_-8Mz9gbYNozM_H0z9dlaTW9K0E@z>

On the current staging-next, rebuild from the parent commit
is more trouble than worth on *-linux.
---
 pkgs/by-name/le/leancrypto/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/le/leancrypto/package.nix b/pkgs/by-name/le/leancrypto/package.nix
index 2706c9c9f38d..d584e9e56eab 100644
--- a/pkgs/by-name/le/leancrypto/package.nix
+++ b/pkgs/by-name/le/leancrypto/package.nix
@@ -29,6 +29,8 @@ stdenv.mkDerivation rec {
       url = "https://github.com/smuellerDD/leancrypto/commit/5daff8c2cc76c5a032ac8508a34aedaaac29f59e.diff";
       hash = "sha256-UDrfibrnN/PpYpH0a9OjF/mhoutuay2cCjWnetGWSbU=";
     })
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # Fix status_tester_json.sh removing TMPDIR on exit
     (fetchpatch {
       url = "https://github.com/smuellerDD/leancrypto/commit/8ebd3f57d20f420285121b39cd97ef958c9a72fa.diff";
@@ -45,9 +47,13 @@ stdenv.mkDerivation rec {
   postPatch = ''
     patchShebangs addon/*.sh apps/tests/*.sh
 
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace internal/tests/status_tester_json.sh --replace-fail /usr/bin/jq "${lib.getExe jq}"
     substituteInPlace apps/tests/csr_tester.sh apps/tests/siggen_tester.sh --replace-fail /usr/bin/openssl "${lib.getExe openssl}"
 
+  ''
+  + ''
     # remove GPLv2 code that shouldn't be used for userspace builds
     # https://github.com/smuellerDD/leancrypto/blob/8920e81b57504bf7504238bcb148f4abc12ae39b/LICENSE
     rm internal/api/errno_private.h internal/api/errno_private-base.h
