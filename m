From: "Fernando J Pando" <fernando.pando@stelligent.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] pyjade fix
Date: Fri, 12 Aug 2016 16:33:41 +0000
Message-ID: <17699.patch.8ca42cf33e73@nixpkgs.nixlore.dev>
In-Reply-To: <17699@nixpkgs.nixlore.dev>
References: <17699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17699/commits/8ca42cf33e738e9b52acfc4ec21836fcda27e293
X-GitHub-Login: nand0p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 90f804a1933f..e20059736b8b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4552,12 +4552,10 @@ in modules // {
       url = "mirror://pypi/p/${pname}/${name}.tar.gz";
       sha256 = "1mycn5cc9cp4fb0i2vzgkkk6d0glnkbilggwb4i99i09vr0vg5cd";
     };
-    buildInputs = with self; [ pyramid_mako nose django jinja2 tornado pyramid Mako ];
+    buildInputs = with self; [ pyramid_mako nose django_1_9 jinja2 tornado pyramid Mako ];
     propagatedBuildInputs = with self; [ six ];
     patchPhase = '' sed -i 's/1.4.99/1.99/' setup.py '';
     checkPhase = '' nosetests pyjade '';
-    doCheck = false;
-    # ImportError: from django.template.loader import BaseLoader cannot import name 'BaseLoader'
     meta = {
       description = "Jade syntax template adapter for Django, Jinja2, Mako and Tornado templates";
       homepage    = "http://github.com/syrusakbary/pyjade";
