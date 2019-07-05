From: "tscholak" <tscholak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pyspark fails: `SyntaxError: invalid syntax`
Date: Fri, 05 Jul 2019 21:58:10 +0000
Message-ID: <64358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64358
X-GitHub-Login: tscholak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`pyspark` won't run because it tries to figure our where the spark home is but to no avail.

### Steps to reproduce
```
$ nix-shell -p "python37.withPackages(ps: with ps; [ pyspark ])"
$ pyspark
  File "/Users/tscholak/.nix-profile/bin/find_spark_home.py", line 2
    export PATH='/nix/store/6lx2gmb5hk4bnyxrm7ldda6yg7rrpbgy-python3-3.7.3/bin:/nix/store/rv0s6hdy0bjzjlrm0xs51lrxhzx5p698-python3.7-pyspark-2.4.3/bin:/nix/store/5fcf9jrs3l4kzcimy5i27jk56wqq90g8-python3.7-setuptools-41.0.1/bin'${PATH:+':'}$PATH
              ^
SyntaxError: invalid syntax
/Users/tscholak/.nix-profile/bin/pyspark: line 24: /bin/load-spark-env.sh: No such file or directory
/Users/tscholak/.nix-profile/bin/pyspark: line 77: /bin/spark-submit: No such file or directory
/Users/tscholak/.nix-profile/bin/pyspark: line 77: exec: /bin/spark-submit: cannot execute: No such file or directory
```

`/Users/tscholak/.nix-profile/bin/find_spark_home.py` is a shell script,
```
#! /nix/store/mlsjkws5zc9dja87npqy8g1vrfx1rf23-bash-4.4-p23/bin/bash -e
export PATH='/nix/store/6lx2gmb5hk4bnyxrm7ldda6yg7rrpbgy-python3-3.7.3/bin:/nix/store/rv0s6hdy0bjzjlrm0xs51lrxhzx5p698-python3.7-pyspark-2.4.3/bin:/nix/store/5fcf9jrs3l4kzcimy5i27jk56wqq90g8-python3.7-setuptools-41.0.1/bin'${PATH:+':'}$PATH
export PYTHONNOUSERSITE='true'
exec -a "$0" "/nix/store/rv0s6hdy0bjzjlrm0xs51lrxhzx5p698-python3.7-pyspark-2.4.3/bin/.find_spark_home.py-wrapped"  "${extraFlagsArray[@]}" "$@"
```
but somehow it got a `.py` extension and is being run by python.

## Workaround
A look into the `pyspark` script shows that `find_spark_home` is not called if the `SPARK_HOME` environment variable is set. Hence this works:
```
$ nix-shell -p "python37.withPackages(ps: with ps; [ pyspark ])"
$ export SPARK_HOME=`sh /Users/tscholak/.nix-profile/bin/find_spark_home.py`
$ pyspark --help
Usage: ./bin/pyspark [options]
...
```

## Technical details
```
$ nix-shell -p nix-info --run "nix-info -m"                                                                                                                                              
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.6.0, macOS 10.14.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.2`
 - channels(tscholak): `"nixpkgs-19.09pre184777.df738814d1b"`
 - channels(root): `"nixpkgs-19.09pre178895.9ebc6ad944c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64358
