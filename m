From: "Damien Cassou" <damien.cassou@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Disable simpleparse on python3 and pypy
Date: Wed, 18 Feb 2015 06:37:54 +0000
Message-ID: <6420.patch.6938b79de8c6@nixpkgs.nixlore.dev>
In-Reply-To: <6420@nixpkgs.nixlore.dev>
References: <6420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6420/commits/6938b79de8c6325e870a8f7e0845b12b8e6a6d22
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 350a8c2551dd..b004753d8232 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9663,6 +9663,8 @@ let
     version = "2.1.1";
     name = "simpleparse-${version}";
 
+    disabled = isPy3k || isPyPy;
+
     src = pkgs.fetchurl {
       url = "https://pypi.python.org/packages/source/S/SimpleParse/SimpleParse-${version}.tar.gz";
       sha256 = "1n8msk71lpl3kv086xr2sv68ppgz6228575xfnbszc6p1mwr64rg";
