From: "Tim Nieradzik" <tim@metastack.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] protobuf: make compatible with Python 3
Date: Tue, 29 Nov 2016 14:07:31 +0000
Message-ID: <20794.patch.63acc5cb3bcd@nixpkgs.nixlore.dev>
In-Reply-To: <20794@nixpkgs.nixlore.dev>
References: <20794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20794/commits/63acc5cb3bcdb99cd7e220636e8dfb1d7e1ccf9b
X-GitHub-Login: tindzk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See also #20738
---
 pkgs/top-level/python-packages.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e558c7d43aeb..8f80851d8ba6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18931,9 +18931,12 @@ in {
   protobuf2_5 = self.protobufBuild pkgs.protobuf2_5;
   protobufBuild = protobuf: buildPythonPackage rec {
     inherit (protobuf) name src;
-    disabled = isPy3k || isPyPy;
+    isV2_6 = versionAtLeast protobuf.version "2.6.0";
+    isV3_0 = versionAtLeast protobuf.version "3.0";
+    pythonVersionSupported = isV2_6 || (isV3_0 && isPy3k);
+    disabled = !pythonVersionSupported || isPyPy;
 
-    propagatedBuildInputs = with self; [ protobuf google_apputils ];
+    propagatedBuildInputs = with self; [ protobuf six ];
 
     prePatch = ''
       while [ ! -d python ]; do
@@ -18942,18 +18945,18 @@ in {
       cd python
     '';
 
-    preConfigure = optionalString (versionAtLeast protobuf.version "2.6.0") ''
+    preConfigure = optionalString isV2_6 ''
       PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION=cpp
       PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION_VERSION=2
     '';
 
-    checkPhase = if versionAtLeast protobuf.version "2.6.0" then ''
+    checkPhase = if isV2_6 then ''
       ${python.executable} setup.py google_test --cpp_implementation
     '' else ''
       ${python.executable} setup.py test
     '';
 
-    installFlags = optional (versionAtLeast protobuf.version "2.6.0") "--install-option='--cpp_implementation'";
+    installFlags = optional isV2_6 "--install-option='--cpp_implementation'";
 
     doCheck = true;
 
