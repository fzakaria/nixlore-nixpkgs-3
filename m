From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] distributed: build for x86 only
Date: Sun, 18 Nov 2018 19:38:48 +0000
Message-ID: <50621.patch.18ef3bae2d1f@nixpkgs.nixlore.dev>
In-Reply-To: <50621@nixpkgs.nixlore.dev>
References: <50621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50621/commits/18ef3bae2d1f45480b60dc40ffdc676e0eb90456
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

x64-darwin + x64-linux
---
 pkgs/development/python-modules/distributed/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/distributed/default.nix b/pkgs/development/python-modules/distributed/default.nix
index 8cafb95547f8..89b7677bf560 100644
--- a/pkgs/development/python-modules/distributed/default.nix
+++ b/pkgs/development/python-modules/distributed/default.nix
@@ -55,6 +55,7 @@ buildPythonPackage rec {
     description = "Distributed computation in Python.";
     homepage = http://distributed.readthedocs.io/en/latest/;
     license = lib.licenses.bsd3;
+    platforms = lib.platforms.x86; # fails on aarch64
     maintainers = with lib.maintainers; [ teh costrouc ];
   };
 }
