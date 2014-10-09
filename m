From: "Christopher Poole" <mail@christopherpoole.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] Disabling Py3k for envisage.
Date: Thu, 09 Oct 2014 07:08:37 +0000
Message-ID: <4430.patch.0f3097b38e8e@nixpkgs.nixlore.dev>
In-Reply-To: <4430@nixpkgs.nixlore.dev>
References: <4430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4430/commits/0f3097b38e8eb145b58a56fc80fba8d3e80b864a
X-GitHub-Login: christopherpoole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 846b9313eda8..cda0e704a3c3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2203,6 +2203,8 @@ let
   envisage = buildPythonPackage {
     name = "envisage";
     version = "4.4.0";
+    disabled = isPy3k;
+
     src = fetchurl {
       url = "https://pypi.python.org/packages/source/e/envisage/envisage-4.4.0.tar.gz";
       md5 = "35547a7b5736de292a264cba4326bca4";
@@ -5047,6 +5049,8 @@ let
   mayavi = buildPythonPackage {
     name = "mayavi";
     version = "4.3.1";
+    disabled = isPy3k;
+
     src = fetchurl {
       url = "https://pypi.python.org/packages/source/m/mayavi/mayavi-4.3.1.tar.gz";
       sha256 = "0ca8zpsxyram98a3k0xa1gw6wc2mxhmjirqxsh1169wc4cymf2ss";
