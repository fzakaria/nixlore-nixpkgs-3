From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] python3Packages.pytest-unmagic: fix for pytest 9.2
Date: Sat, 12 Dec 2026 15:19:50 +0000
Message-ID: <601400.patch.6b7281e2ffbf@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/6b7281e2ffbf9982985b7cc6eb129d869dd196fa
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151950.OFzlW09N_cpU5b39nWtzKSKXafVD5V55icdmbINtYpk@z>

---
 .../python-modules/pytest-unmagic/default.nix          | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/pytest-unmagic/default.nix b/pkgs/development/python-modules/pytest-unmagic/default.nix
index 60e911fec185..6af901c64c79 100644
--- a/pkgs/development/python-modules/pytest-unmagic/default.nix
+++ b/pkgs/development/python-modules/pytest-unmagic/default.nix
@@ -20,6 +20,16 @@ buildPythonPackage rec {
     hash = "sha256-M7eTZmLkSm1XGgF3ijzenkXcy8zBawauM9+AUxA9RDg=";
   };
 
+  # Adjust for newer dependencies.
+  # Remove when https://github.com/dimagi/pytest-unmagic/pull/11 is merged.
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "flit_core >=3.2,<4" "flit_core"
+    substituteInPlace tests/test_fixtures.py \
+      --replace-fail 'test_fixture_uses_fixture.py:9' 'test_fixture_uses_fixture.py:8' \
+      --replace-fail 'test_basic.py:4' 'test_basic.py:3'
+  '';
+
   build-system = [
     flit-core
   ];
