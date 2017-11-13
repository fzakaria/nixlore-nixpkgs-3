From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] python.pkgs: remove duplicate file mnemonic
Date: Mon, 13 Nov 2017 04:21:21 +0000
Message-ID: <31585.patch.7104c7eb04fb@nixpkgs.nixlore.dev>
In-Reply-To: <31585@nixpkgs.nixlore.dev>
References: <31585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31585/commits/7104c7eb04fbbde358dbb5cb5d3124f2a7b9277d
X-GitHub-Login: jascase901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already have pkgs/development/python-modules/mnemonic/default.nix

(cherry picked from commit 6667d021d5cc7e30e99acc2e1af6e63b82d7306f)
---
 pkgs/development/python-modules/mnemonic.nix | 21 --------------------
 1 file changed, 21 deletions(-)
 delete mode 100644 pkgs/development/python-modules/mnemonic.nix

diff --git a/pkgs/development/python-modules/mnemonic.nix b/pkgs/development/python-modules/mnemonic.nix
deleted file mode 100644
index 9f71fdb8e741..000000000000
--- a/pkgs/development/python-modules/mnemonic.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{ lib, fetchurl, buildPythonPackage, pbkdf2 }:
-
-buildPythonPackage rec {
-  pname = "mnemonic";
-  version = "0.17";
-  name = "${pname}-${version}";
-
-  src = fetchurl {
-    url = "mirror://pypi/m/${pname}/${name}.tar.gz";
-    sha256 = "1hq6xb47jagfqf65iwcrh0065mj3521d2mxmahg7vfraihqyqdjn";
-  };
-
-  propagatedBuildInputs = [ pbkdf2 ];
-
-  meta = {
-    description = "Implementation of Bitcoin BIP-0039";
-    homepage = https://github.com/trezor/python-mnemonic;
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ np ];
-  };
-}
