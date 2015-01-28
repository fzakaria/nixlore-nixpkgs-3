From: "Damien Cassou" <damien.cassou@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix pythonPackages.vobject not building in Python3
Date: Wed, 28 Jan 2015 12:04:48 +0000
Message-ID: <6026.patch.cda6c039d3ac@nixpkgs.nixlore.dev>
In-Reply-To: <6026@nixpkgs.nixlore.dev>
References: <6026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6026/commits/cda6c039d3ac783f0de51fe7f68a4fb5b0ba0135
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f73a1919643a..a1397bc65302 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7451,6 +7451,8 @@ let
       sha256 = "1xanqn7rn96841s3lim5lnx5743gc4kyfg4ggj1ys5r0gw8i6har";
     };
 
+    disabled = isPy3k;
+
     propagatedBuildInputs = with self; [ dateutil ];
 
     meta = with stdenv.lib; {
