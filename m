From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] unbound: 1.26.2 -> 1.26.3
Date: Sat, 12 Dec 2026 15:19:20 +0000
Message-ID: <601400.patch.de0d9a16668f@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/de0d9a16668f904d6636e6078a5684dc0d261561
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151920.h_2BSqLmA__3PgAayTupdmkFh7JdbYJqfeYM6pVKt5A@z>

https://community.nlnetlabs.nl/t/unbound-1-26-3-released/3531
https://nlnetlabs.nl/projects/unbound/security-advisories/

Fixes the following CVEs:

- CVE-2026-133557
- CVE-2026-133569
- CVE-2026-129515
- CVE-2026-131913
- CVE-2026-129554
- CVE-2026-133572
- CVE-2026-134904
- CVE-2026-134909
- CVE-2026-134918
- CVE-2026-137154
- CVE-2026-134912

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/un/unbound/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unbound/package.nix b/pkgs/by-name/un/unbound/package.nix
index 02dc97ff460e..e0b0d1cadfd5 100644
--- a/pkgs/by-name/un/unbound/package.nix
+++ b/pkgs/by-name/un/unbound/package.nix
@@ -65,13 +65,13 @@ assert lib.assertMsg (
 ) "unbound: withDoQ requires OpenSSL with QUIC support (OpenSSL >= 3.5)";
 stdenv.mkDerivation (finalAttrs: {
   pname = "unbound";
-  version = "1.26.2";
+  version = "1.26.3";
 
   src = fetchFromGitHub {
     owner = "NLnetLabs";
     repo = "unbound";
     tag = "release-${finalAttrs.version}";
-    hash = "sha256-2CcDPUwzBRjRFzkXVinc7N956Cieb5QSS3BqDfFGgz0=";
+    hash = "sha256-BX+5+lZGgFFhGVGW8hAvSjrpT2jc8yOwhlSSTfqjgB4=";
   };
 
   # Fix build with SWIG 4.5
