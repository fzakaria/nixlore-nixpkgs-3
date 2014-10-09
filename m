From: "Christopher Poole" <mail@christopherpoole.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] Disabling Py3k for pyface.
Date: Thu, 09 Oct 2014 07:08:36 +0000
Message-ID: <4430.patch.46233bfed3c6@nixpkgs.nixlore.dev>
In-Reply-To: <4430@nixpkgs.nixlore.dev>
References: <4430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4430/commits/46233bfed3c60d007631ffe1f39fea4b173a9e38
X-GitHub-Login: christopherpoole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 33b92bc0fdb6..846b9313eda8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6953,6 +6953,8 @@ let
   pyface = buildPythonPackage {
     name = "pyface";
     version = "4.4.0";
+    disabled = isPy3k;
+
     src = fetchurl {
       url = "https://pypi.python.org/packages/source/p/pyface/pyface-4.4.0.tar.gz";
       md5 = "0e8667a365042310b7302d968e067e5b";
