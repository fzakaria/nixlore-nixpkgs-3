From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python spyder: 2.3.7 -> 2.3.8
Date: Wed, 02 Dec 2015 12:26:43 +0000
Message-ID: <11389.c161277301@nixpkgs.nixlore.dev>
In-Reply-To: <11389@nixpkgs.nixlore.dev>
References: <11389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11389#issuecomment-161277301
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have the setuptools shim to inject setuptools before distutils. Our problem is different (python2.7 dependencies on python3 project):

```
$ nix-shell -A python3Packages.spyder --command "echo \$PYTHONPATH" -I /home/ielectric/dev                                                                                
/nix/store/hjf8sarhrlvdjz942gs85q4vcg0dghr3-pyside-1.2.2/lib/python2.7/site-packages:/nix/store/hjf8sarhrlvdjz942gs85q4vcg0dghr3-pyside-1.2.2/lib/python2.7/site-packages:/nix/store/91jyivagg6yga9nd2znsvxd66806fbk4-pylint-1.4.1/lib/python2.7/site-packages:/nix/store/91jyivagg6yga9nd2znsvxd66806fbk4-pylint-1.4.1/lib/python2.7/site-packages:/nix/store/lwyc3qn72mm5lddbf4bl5h8hra17dz9m-python2.7-astroid-1.3.4/lib/python2.7/site-packages:/nix/store/lwyc3qn72mm5lddbf4bl5h8hra17dz9m-python2.7-astroid-1.3.4/lib/python2.7/site-packages:/nix/store/56s3fp1fh3099x067pnk37cljjcjls85-python2.7-logilab-common-0.63.2/lib/python2.7/site-packages:/nix/store/56s3fp1fh3099x067pnk37cljjcjls85-python2.7-logilab-common-0.63.2/lib/python2.7/site-packages:/nix/store/wh4wi0cl6m208h7ml8h5pv68vzqlhdj5-python2.7-unittest2-1.1.0/lib/python2.7/site-packages:/nix/store/wh4wi0cl6m208h7ml8h5pv68vzqlhdj5-python2.7-unittest2-1.1.0/lib/python2.7/site-packages:/nix/store/jhpm56qljlcwsdyhr54ncafkxh48zmgc-python2.7-six-1.9.0/lib/python2.7/site-packages:/nix/store/jhpm56qljlcwsdyhr54ncafkxh48zmgc-python2.7-six-1.9.0/lib/python2.7/site-packages:/nix/store/q04znh7k9pcagcxqmlxz0qqsdfki0scw-python-recursive-pth-loader-1.0/lib/python2.7/site-packages:/nix/store/q04znh7k9pcagcxqmlxz0qqsdfki0scw-python-recursive-pth-loader-1.0/lib/python2.7/site-packages:/nix/store/v9pq6f0s1r5fdybqc7pbv7mkb33lx9yy-python-2.7.10/lib/python2.7/site-packages:/nix/store/v9pq6f0s1r5fdybqc7pbv7mkb33lx9yy-python-2.7.10/lib/python2.7/site-packages:/nix/store/x3gfdavv38ghprna3z47grarwblgwb7f-python2.7-setuptools-18.2/lib/python2.7/site-packages:/nix/store/x3gfdavv38ghprna3z47grarwblgwb7f-python2.7-setuptools-18.2/lib/python2.7/site-packages:/nix/store/2wxmwq26ya78ydg2mxbsg53mqrvc1p9j-python2.7-argparse-1.4.0/lib/python2.7/site-packages:/nix/store/2wxmwq26ya78ydg2mxbsg53mqrvc1p9j-python2.7-argparse-1.4.0/lib/python2.7/site-packages:/nix/store/nd0zccd29gh36f909y9cd4i786qdixji-python2.7-traceback2-1.4.0/lib/python2.7/site-packages:/nix/store/nd0zccd29gh36f909y9cd4i786qdixji-python2.7-traceback2-1.4.0/lib/python2.7/site-packages:/nix/store/rg3f9fxw4nc1p5fjf6a1zzsvd5chpraq-python2.7-pbr-1.8.1/lib/python2.7/site-packages:/nix/store/rg3f9fxw4nc1p5fjf6a1zzsvd5chpraq-python2.7-pbr-1.8.1/lib/python2.7/site-packages:/nix/store/rpii6kg1i63j8p7np94p6fkdqwwwhg87-python2.7-linecache2-1.0.0/lib/python2.7/site-packages:/nix/store/rpii6kg1i63j8p7np94p6fkdqwwwhg87-python2.7-linecache2-1.0.0/lib/python2.7/site-packages
```
