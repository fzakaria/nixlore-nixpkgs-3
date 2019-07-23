From: "Wael M. Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jsondiff: patch setup.py to prevent creating bin/jsondiff
Date: Tue, 23 Jul 2019 21:19:59 +0000
Message-ID: <65316.patch.d99c6ccecebe@nixpkgs.nixlore.dev>
In-Reply-To: <65316@nixpkgs.nixlore.dev>
References: <65316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65316/commits/d99c6ccecebe0723d8700d5677f699b632f56fd9
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pythonPackages.jsonpatch also creates bin/jsondiff, and packages
depending on both are not usable.
---
 pkgs/development/python-modules/jsondiff/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/jsondiff/default.nix b/pkgs/development/python-modules/jsondiff/default.nix
index 73017ee68b10..6b254a7221af 100644
--- a/pkgs/development/python-modules/jsondiff/default.nix
+++ b/pkgs/development/python-modules/jsondiff/default.nix
@@ -12,6 +12,10 @@ buildPythonPackage rec {
     sha256 = "00v3689175aqzdscrxpffm712ylp8jvcpqdg51ca22ni6721p51l";
   };
 
+  postPatch = ''
+    sed -e "/'jsondiff=jsondiff.cli:main_deprecated',/d" -i setup.py
+  '';
+
   # No tests
   doCheck = false;
 
