From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/16] remove unneeded pytest test skip
Date: Mon, 06 Jan 2014 22:49:29 +0000
Message-ID: <1467.patch.c72d59881fa7@nixpkgs.nixlore.dev>
In-Reply-To: <1467@nixpkgs.nixlore.dev>
References: <1467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1467/commits/c72d59881fa79be33f8bc2c20c5fc0dfd81c6f33
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c65eea991234..b05c670aab6a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1239,15 +1239,11 @@ pythonPackages = modules // import ./python-packages-generated.nix {
       # broken on python3, fixed in master, remove in next release
       rm doc/en/plugins_index/test_plugins_index.py
 
-      # see https://bitbucket.org/hpk42/pytest/issue/418/test-failures-with-python-275-and-pytest
-      sed -i "/test_unicode/i\    @pytest.mark.xfail" testing/test_assertion.py
-
       # don't test bash builtins
       rm testing/test_argcomplete.py
 
       # yaml test are failing
       rm doc/en/example/nonpython/test_simple.yml
-
     '';
 
     propagatedBuildInputs = [ py ]
