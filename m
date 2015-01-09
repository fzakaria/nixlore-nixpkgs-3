From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python switch from gcc to cc cause distutils to fail compilation of C code
Date: Fri, 09 Jan 2015 07:23:24 +0000
Message-ID: <5655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5655
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commits 28b6fb61e651a3e2cca57d087781e7ba6ab45e7c and 05edd656f6bdecde31eb0270209cfc7e2320caad seems to have exposed a weakness in Python distutils. An abbreviated diff of `diff -u rhghn8brqrz4j5ndkhwnm4afqjvk7zi8-python-2.7.9/lib/python2.7/_sysconfigdata.py w5jgkh7p4ywvirrad3bj9c6a0n3f9m6c-python-2.7.9/lib/python2.7/_sysconfigdata.py` reveals the following changes I believe are caused by those commits:

``` diff
@@ -23 +23 @@
- 'CC': 'gcc -pthread',
+ 'CC': 'cc -pthread',
@@ -33 +33 @@
- 'CXX': 'g++ -pthread',
+ 'CXX': 'c++ -pthread',
@@ -370 +370 @@
- 'LDSHARED': 'gcc -pthread -shared -lgcc_s',
+ 'LDSHARED': 'cc -pthread -shared -lgcc_s',
@@ -365 +365 @@
- 'LDCXXSHARED': 'g++ -pthread -shared',
+ 'LDCXXSHARED': 'c++ -pthread -shared',
@@ -370 +370 @@
- 'LDSHARED': 'gcc -pthread -shared -lgcc_s',
+ 'LDSHARED': 'cc -pthread -shared -lgcc_s',
```

Unfortunately these mix poorly with distutils' simple [gcc/g++ detection](https://hg.python.org/cpython/file/1c3f8d044589/Lib/distutils/unixccompiler.py#l211):

``` python
    def _is_gcc(self, compiler_name):
        return "gcc" in compiler_name or "g++" in compiler_name
```

which in turn causes distutils to use compiler flags that will fail to compile/link C (and presumably C++) code. Relevant extract from the [distutils code](https://hg.python.org/cpython/file/1c3f8d044589/Lib/distutils/unixccompiler.py#l214):

``` python
        compiler = os.path.basename(sysconfig.get_config_var("CC"))
        …
        elif self._is_gcc(compiler):
            return "-Wl,-R" + dir
        else:
            return "-R" + dir
```

This issue appear to affect at least the Python modules [ldap](http://hydra.nixos.org/build/18552425/log#line-92) and [pycdio](http://hydra.nixos.org/build/18565562/log#line-39).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5655
