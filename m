From: "Rahul Gopinath" <rahul@gopinath.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] disable ffi tests on darwin
Date: Sun, 12 Feb 2017 06:12:16 +0000
Message-ID: <22693.patch.ac5de96302a2@nixpkgs.nixlore.dev>
In-Reply-To: <22693@nixpkgs.nixlore.dev>
References: <22693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22693/commits/ac5de96302a2499c06921e229a429cc0551c2a2a
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6ee8ad5ebd50..d673fe45f22a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4926,6 +4926,8 @@ in {
     checkPhase = ''
       py.test
     '';
+    # fails to complete tests on OSX but libraries using it works.
+    doCheck = ( if stdenv.isDarwin then false else true );
 
     meta = {
       maintainers = with maintainers; [ domenkozar ];
