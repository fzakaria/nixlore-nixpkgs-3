From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] yle-dl: 2.31 -> 20190614
Date: Wed, 28 Aug 2019 21:22:39 +0000
Message-ID: <67656.patch.93e5de598495@nixpkgs.nixlore.dev>
In-Reply-To: <67656@nixpkgs.nixlore.dev>
References: <67656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67656/commits/93e5de598495436559f5022fb0bcc3aa1691e27c
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/yle-dl/default.nix | 24 ++++++++++++++++++------
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/misc/yle-dl/default.nix b/pkgs/tools/misc/yle-dl/default.nix
index 303722aac0b8..79eef84b1bdb 100644
--- a/pkgs/tools/misc/yle-dl/default.nix
+++ b/pkgs/tools/misc/yle-dl/default.nix
@@ -1,23 +1,35 @@
-{ stdenv, fetchFromGitHub, rtmpdump, php, pythonPackages, ffmpeg }:
+{ lib, fetchFromGitHub, rtmpdump, php, pythonPackages, ffmpeg }:
 
 pythonPackages.buildPythonApplication rec {
-  name = "yle-dl-${version}";
-  version = "2.31";
+  pname = "yle-dl";
+  version = "20190614";
 
   src = fetchFromGitHub {
     owner = "aajanki";
     repo = "yle-dl";
     rev = version;
-    sha256 = "0k93p9csyjm0w33diwl5s22kzs3g78jl3n9k8nxxpqrybfjl912f";
+    sha256 = "1995528c4h7gr1zxs3f2ja1vaw16gbvbig4ra81x78270s5025l9";
   };
 
-  propagatedBuildInputs = with pythonPackages; [ lxml pyamf pycrypto requests future ffmpeg ];
+  propagatedBuildInputs = with pythonPackages; [
+    attrs
+    ConfigArgParse
+    ffmpeg
+    future
+    lxml
+    mini-amf
+    pyamf
+    pycrypto
+    pycryptodomex
+    requests
+  ];
+
   pythonPath = [ rtmpdump php ];
 
   doCheck = false; # tests require network access
   checkInputs = with pythonPackages; [ pytest pytestrunner ];
 
-  meta = with stdenv.lib; {
+  meta = with lib; {
     description = "Downloads videos from Yle (Finnish Broadcasting Company) servers";
     homepage = https://aajanki.github.io/yle-dl/;
     license = licenses.gpl3;
