From: "Valentin Lorentz" <progval+git@progval.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python: limnoria: Add optional dependencies and enable tests.
Date: Sat, 11 Apr 2020 12:22:31 +0000
Message-ID: <84989.patch.cf88f5e61df8@nixpkgs.nixlore.dev>
In-Reply-To: <84989@nixpkgs.nixlore.dev>
References: <84989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84989/commits/cf88f5e61df8531cf515642ee36b34f288b98841
X-GitHub-Login: progval
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These dependencies are optional at runtime, but nice to have.
They are already required to run all tests.

They are all listed in the source 'requirements.txt' file.
---
 .../python-modules/limnoria/default.nix       | 33 +++++++++++++++++--
 1 file changed, 30 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/limnoria/default.nix b/pkgs/development/python-modules/limnoria/default.nix
index 6f0532a390a9..52081642d8d7 100644
--- a/pkgs/development/python-modules/limnoria/default.nix
+++ b/pkgs/development/python-modules/limnoria/default.nix
@@ -2,7 +2,16 @@
 , buildPythonPackage
 , fetchPypi
 , isPy27
-, pkgs
+, procps
+, chardet
+, pytz
+, python-dateutil
+, python-gnupg
+, feedparser
+, sqlalchemy
+, pysocks
+, mock
+, cryptography
 }:
 
 buildPythonPackage rec {
@@ -17,10 +26,28 @@ buildPythonPackage rec {
 
   patchPhase = ''
     sed -i 's/version=version/version="${version}"/' setup.py
+
+    # Unix's test suite assumes /bin/ls and /boot exists
+    sed -i 's|/bin/ls|ls|' plugins/Unix/test.py
+    sed -i 's|boot|bin|' plugins/Unix/test.py
   '';
-  buildInputs = [ pkgs.git ];
 
-  doCheck = false;
+  checkInputs = [
+    procps
+    chardet
+    pytz
+    python-dateutil
+    python-gnupg
+    feedparser
+    sqlalchemy
+    pysocks
+    mock
+    cryptography
+  ];
+
+  checkPhase = ''
+    python scripts/supybot-test --no-network test --plugins-dir=./plugins/
+  '';
 
   meta = with lib; {
     description = "A modified version of Supybot, an IRC bot";
