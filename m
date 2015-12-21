From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python mathics: patch to allow current sympy
Date: Mon, 21 Dec 2015 08:22:26 +0000
Message-ID: <11857.patch.3b939522976f@nixpkgs.nixlore.dev>
In-Reply-To: <11857@nixpkgs.nixlore.dev>
References: <11857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11857/commits/3b939522976fd4e7bfb5d7f23fd5af14e68c34a8
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a8842516f3a9..9d1815f22a34 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10019,6 +10019,10 @@ in modules // {
 
     buildInputs = with self; [ pexpect ];
 
+    prePatch = ''
+      substituteInPlace setup.py --replace "sympy==0.7.6" "sympy"
+    '';
+
     propagatedBuildInputs = with self; [
       argparse
       cython
