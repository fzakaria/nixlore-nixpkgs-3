From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python.pkgs: do not pin django version
Date: Mon, 05 Jun 2017 11:17:19 +0000
Message-ID: <26397.patch.d25c87c36d9e@nixpkgs.nixlore.dev>
In-Reply-To: <26397@nixpkgs.nixlore.dev>
References: <26397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26397/commits/d25c87c36d9e6a265de985f37c7cf611a8184951
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

instead, override the package set and set `django = super.django_1_8`.
---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0591e6251b4c..ac8dc25e8235 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13480,7 +13480,7 @@ in {
     propagatedBuildInputs = with self; [
       cython
       sympy
-      django_1_8
+      django
       ply
       mpmath
       dateutil
