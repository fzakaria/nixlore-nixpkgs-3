From: "Luis Pedro Coelho" <luis@luispedro.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.natbib: fix for Python 3.5
Date: Tue, 13 Dec 2016 10:46:36 +0000
Message-ID: <21114.patch.ce25b0c39577@nixpkgs.nixlore.dev>
In-Reply-To: <21114@nixpkgs.nixlore.dev>
References: <21114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21114/commits/ce25b0c3957740bca9243270f7a98cece7823438
X-GitHub-Login: luispedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pathlib is part of the standard library starting in version 3.5.
---
 pkgs/top-level/python-packages.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 87cd2970fabe..f3ca8aa29e44 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8250,8 +8250,9 @@ in {
         pytestflakes
         pytestpep8
         mock
-        pathlib
-      ];
+      ]
+      # pathlib was made part of standard library in 3.5:
+      ++ (optionals (pythonOlder "3.4") [ pathlib ]);
 
     meta = {
       description = "Natural sorting for python";
