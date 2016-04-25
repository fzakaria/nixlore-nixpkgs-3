From: "Allen Nelson" <anelson@narrativescience.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] put name in url, use sha256
Date: Mon, 25 Apr 2016 17:50:57 +0000
Message-ID: <14985.patch.9ae13d7f2842@nixpkgs.nixlore.dev>
In-Reply-To: <14985@nixpkgs.nixlore.dev>
References: <14985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14985/commits/9ae13d7f284200c73ab38e7350a98dca47239f26
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8c3eaec61baa..6ae171054a65 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2483,8 +2483,8 @@ in modules // {
       name = "botocore-${version}";
       version = "1.3.30";
       src = pkgs.fetchurl {
-        url = "https://pypi.python.org/packages/6c/79/5d3abfb9fffe4a8cb0a113f088c1012743cf40db805aaac625b2e3cf2111/botocore-1.3.30.tar.gz";
-        md5 = "0bbccf3385a0e509e5a674ddb2d27752";
+        url = "https://pypi.python.org/packages/source/b/botocore/${name}.tar.gz";
+        sha256 = "12c6xjvlvgaz6rlzfy6x1k7xan8lhxgw3c5bgh5dlpfhz7kf5m2v";
       };
     };
   in buildPythonPackage rec {
