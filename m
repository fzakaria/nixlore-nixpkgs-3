From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] pythonPackages.sphinxcontrib-spelling: missing dependency pbr
Date: Tue, 16 Aug 2016 22:19:24 +0000
Message-ID: <17783.patch.ac2869cd2145@nixpkgs.nixlore.dev>
In-Reply-To: <17783@nixpkgs.nixlore.dev>
References: <17783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17783/commits/ac2869cd2145e5b412703090a4e29dbd7cffb583
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f6a01b93040258d403065da37b26aff62dbadd46)
---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 29da2726e774..6fbc5f346115 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -23033,7 +23033,7 @@ in modules // {
       url = "mirror://pypi/s/${pname}/${name}.tar.gz";
       sha256 = "1f0fymrk4kvhqs0vj9gay4lhacxkfrlrpj4gvg0p4wjdczplxd3z";
     };
-    propagatedBuildInputs = with self; [ sphinx pyenchant];
+    propagatedBuildInputs = with self; [ sphinx pyenchant pbr ];
     # No tests included
     doCheck = false;
     meta = {
