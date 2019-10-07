From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pythonPackages.datashader: mark broken
Date: Mon, 07 Oct 2019 23:43:31 +0000
Message-ID: <70684.patch.ff7b5591c552@nixpkgs.nixlore.dev>
In-Reply-To: <70684@nixpkgs.nixlore.dev>
References: <70684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70684/commits/ff7b5591c552afecce08eb9148ed1dbb87cfce32
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Numpy has become much stricter on it's type usage.
This package is no longer compatible with the latest numpy.
---
 pkgs/development/python-modules/datashader/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/datashader/default.nix b/pkgs/development/python-modules/datashader/default.nix
index 8ce3012513c4..c95c362e99c8 100644
--- a/pkgs/development/python-modules/datashader/default.nix
+++ b/pkgs/development/python-modules/datashader/default.nix
@@ -81,5 +81,7 @@ buildPythonPackage rec {
     homepage = https://datashader.org;
     license = licenses.bsd3;
     maintainers = [ maintainers.costrouc ];
+    # numpy is much stricter on types, this package is no longer valid
+    broken = true;
   };
 }
