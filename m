From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/85] pythonPackages.sphinx-jinja: missing dependency pbr
Date: Thu, 06 Oct 2016 05:49:30 +0000
Message-ID: <19284.patch.fcbcfa25fdd5@nixpkgs.nixlore.dev>
In-Reply-To: <19284@nixpkgs.nixlore.dev>
References: <19284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19284/commits/fcbcfa25fdd505cd9ae8b5e8a9a3035debcd24c4
X-GitHub-Login: DerTim1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 434f8e4e866c638916b31cff4fcf018c307b6405)
---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6fbc5f346115..0ab374426d7b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -23052,7 +23052,7 @@ in modules // {
       url = "mirror://pypi/s/${pname}/${name}.tar.gz";
       sha256 = "1zsnhc573rvaww9qqyzs4f5h4hhvxklvppv14450vi5dk8rij81z";
     };
-    buildInputs = with self; [ sphinx-testing pytest];
+    buildInputs = with self; [ sphinx-testing pytest pbr];
     propagatedBuildInputs = with self; [ sphinx blockdiag ];
     checkPhase = ''
       py.test -k "not test_build_epub"
