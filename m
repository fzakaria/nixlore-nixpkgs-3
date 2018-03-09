From: "xeji" <xeji@cat3.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] errbot: fix build
Date: Fri, 09 Mar 2018 22:15:25 +0000
Message-ID: <36701.patch.6b1e4d9218b5@nixpkgs.nixlore.dev>
In-Reply-To: <36701@nixpkgs.nixlore.dev>
References: <36701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36701/commits/6b1e4d9218b508a9cc32b9fbdba1e4462649f6d7
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was broken because of version restrictions for dependencies
cryptography and pyOpenSSL that are not needed for python >= 3.4.
---
 pkgs/applications/networking/errbot/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/errbot/default.nix b/pkgs/applications/networking/errbot/default.nix
index 8664e38a8ed6..af4004598798 100644
--- a/pkgs/applications/networking/errbot/default.nix
+++ b/pkgs/applications/networking/errbot/default.nix
@@ -13,9 +13,12 @@ pythonPackages.buildPythonApplication rec {
 
   LC_ALL = "en_US.utf8";
 
+  # restrictions on cryptography and pyOpenSSL are obsolete with python >=3.4 and broke build
   postPatch = ''
     substituteInPlace setup.py \
-      --replace dnspython3 dnspython
+      --replace dnspython3 dnspython \
+      --replace "cryptography<2.1.0" "cryptography" \
+      --replace "pyOpenSSL<17.3.0" "pyOpenSSL"
   '';
 
   # tests folder is not included in release
