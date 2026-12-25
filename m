From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.starlette: backport four CVE fixes
Date: Fri, 25 Dec 2026 00:05:35 +0000
Message-ID: <607089.patch.a174f3c60d0e@nixpkgs.nixlore.dev>
In-Reply-To: <607089@nixpkgs.nixlore.dev>
References: <607089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607089/commits/a174f3c60d0ea726efcd2a3366574a0c95e6d07c
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2026-155725, CVE-2026-155940, CVE-2026-152758,
CVE-2026-156195.

CVE-2026-155725 requires adaptation to the older multipart
parser.

Fixes #606447

Not-cherry-picked-because: bump to 1.11.2 has breaking changes.

Assisted-by: Codex, GPT-6.3-Astra medium
---
 .../starlette/CVE-2026-155725.patch           | 28 +++++++++++++++++++
 .../python-modules/starlette/default.nix      | 20 +++++++++++++
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/starlette/CVE-2026-155725.patch

diff --git a/pkgs/development/python-modules/starlette/CVE-2026-155725.patch b/pkgs/development/python-modules/starlette/CVE-2026-155725.patch
new file mode 100644
index 000000000000..d0598c16e0a6
--- /dev/null
+++ b/pkgs/development/python-modules/starlette/CVE-2026-155725.patch
@@ -0,0 +1,28 @@
+Backport https://github.com/Kludex/starlette/commit/df0dada6c26a1c427e416d8f01b36783d9e8807c
+to 1.7.0, which passes the charset directly to the decoder. Always use
+UTF-8 with the existing Latin-1 fallback for multipart fields.
+
+--- a/starlette/formparsers.py
++++ b/starlette/formparsers.py
+@@ -250,10 +250,7 @@
+     async def parse(self) -> FormData:
+         # Parse the Content-Type header to get the multipart boundary.
+         _, params = parse_options_header(self.headers["Content-Type"])
+-        charset = params.get(b"charset", "utf-8")
+-        if isinstance(charset, bytes):
+-            charset = charset.decode("latin-1")
+-        self._charset = charset
++        self._charset = "utf-8"
+         try:
+             boundary = params[b"boundary"]
+         except KeyError:
+--- a/tests/test_formparsers.py
++++ b/tests/test_formparsers.py
+@@ -618,6 +618,7 @@
+     [
+         ("utf-8", b"\xc4\x99\xc5\xbc\xc4\x87", "ężć"),
+         ("utf-8", b"\xe9", "é"),
++        ("latin-1", b"\xc4\x99\xc5\xbc\xc4\x87", "ężć"),
+         ("invalid-charset", b"\xe9", "é"),
+     ],
+ )
diff --git a/pkgs/development/python-modules/starlette/default.nix b/pkgs/development/python-modules/starlette/default.nix
index 6cfc77d6d44b..f7ad8de87a10 100644
--- a/pkgs/development/python-modules/starlette/default.nix
+++ b/pkgs/development/python-modules/starlette/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
 
   # build-system
   hatchling,
@@ -39,6 +40,25 @@ buildPythonPackage rec {
     hash = "sha256-5/gQtC0JbQM7eSQeu2aVJtD63v4LjnbSSC0jF96e958=";
   };
 
+  patches = [
+    ./CVE-2026-155725.patch
+    (fetchpatch {
+      name = "CVE-2026-155940.patch";
+      url = "https://github.com/Kludex/starlette/commit/a021cf82f5ba18beba9218c120ee4101fdfffaef.patch";
+      hash = "sha256-64Q8ENRwqTLmN9+ACJwzvgUCjzq/fF96bhxEjYjZVXg=";
+    })
+    (fetchpatch {
+      name = "CVE-2026-152758.patch";
+      url = "https://github.com/Kludex/starlette/commit/0fad45dd4cb5d13e34aee2b58d5f8fbd72e3c64d.patch";
+      hash = "sha256-8mB7CVp1XRUSGZ5dsZAeOQGfdxjEIOG6p1q1ol0H3n4=";
+    })
+    (fetchpatch {
+      name = "CVE-2026-156195.patch";
+      url = "https://github.com/Kludex/starlette/commit/d15d13d2e5fc169c86195f8dcd822c4bbd1be7d0.patch";
+      hash = "sha256-6cH2gdZc0mWdT/GOIv3DnKi4RDyHYva9aXQRbXnPZaw=";
+    })
+  ];
+
   build-system = [ hatchling ];
 
   dependencies = [ anyio ];
