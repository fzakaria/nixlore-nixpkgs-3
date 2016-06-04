From: "Azul" <mail@azulinho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pygit2: add six, required dependency for pygit2 0.24.x
Date: Sat, 04 Jun 2016 22:11:31 +0000
Message-ID: <15986.patch.b29e4720c29b@nixpkgs.nixlore.dev>
In-Reply-To: <15986@nixpkgs.nixlore.dev>
References: <15986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15986/commits/b29e4720c29b2c7177b83416b6afcc073a14b15a
X-GitHub-Login: Azulinho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

latest build of pygit2 from wheel failing, it requires six

```
creating build/bdist.linux-x86_64/wheel/pygit2-0.24.0.dist-info/WHEEL
installing
/tmp/nix-build-python2.7-pygit2-0.24.0.drv-0/pygit2-0.24.0/dist /tmp/nix-build-python2.7-pygit2-0.24.0.drv-0/pygit2-0.24.0
Ignoring indexes: https://pypi.python.org/simple
Processing ./pygit2-0.24.0-cp27-cp27mu-linux_x86_64.whl
Collecting six (from pygit2==0.24.0)
  Could not find a version that satisfies the requirement six (from pygit2==0.24.0) (from versions: )
  No matching distribution found for six (from pygit2==0.24.0)
  builder for ‘/nix/store/84kvvycmhjg6fqpnxhh6k2xh6h5zbykz-python2.7-pygit2-0.24.0.drv’ failed with exit code 1
  cannot build derivation ‘/nix/store/mdpmiy430cbvqmxj0lc9vvq575d6d639-python2.7-powerline-2.1.4.drv’: 1 dependencies couldn't be built
  cannot build derivation ‘/nix/store/5nxmmixwf0wfml3hqqf8si1dk7j16c5r-all.drv’: 1 dependencies couldn't be built
  error: build of ‘/nix/store/5nxmmixwf0wfml3hqqf8si1dk7j16c5r-all.drv’ failed

```
---
 pkgs/top-level/python-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9588a0142487..da2320982913 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16969,6 +16969,7 @@ in modules // {
       export DYLD_LIBRARY_PATH="${pkgs.libgit2}/lib"
     '' else "" );
 
+    buildInputs = with self; [ six ];
     propagatedBuildInputs = with self; [ pkgs.libgit2 ] ++ optionals (!isPyPy) [ cffi ];
 
     preCheck = ''
