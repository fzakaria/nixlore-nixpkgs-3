From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.fipy: init at 3.3
Date: Thu, 18 Jul 2019 21:22:14 +0000
Message-ID: <65035.c512992691@nixpkgs.nixlore.dev>
In-Reply-To: <65035@nixpkgs.nixlore.dev>
References: <65035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65035#issuecomment-512992691
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python27Packages.pysparse` fails to build on Darwin with the following error:

```
builder for '/nix/store/ywgvqx50gz794d6zz6i29md2qz2pr7wf-python2.7-pysparse-1.1.1-dev.drv' failed with exit code 1; last 10 log lines:
      self.calc_info()
    File "/nix/store/0kfl9gvfhazc0m8yak0k4pnr535ww11n-python2.7-numpy-1.16.4/lib/python2.7/site-packages/numpy/distutils/system_info.py", line 1700, in calc_info
      lib = self.has_cblas(info)
    File "/nix/store/0kfl9gvfhazc0m8yak0k4pnr535ww11n-python2.7-numpy-1.16.4/lib/python2.7/site-packages/numpy/distutils/system_info.py", line 1743, in has_cblas
      extra_postargs=info.get('extra_link_args', []))
    File "/nix/store/m96dlplafzcpmy8sbvgkq4r5ny55w4gg-python-2.7.16/lib/python2.7/distutils/ccompiler.py", line 700, in link_executable
      debug, extra_preargs, extra_postargs, None, target_lang)
    File "/nix/store/m96dlplafzcpmy8sbvgkq4r5ny55w4gg-python-2.7.16/lib/python2.7/distutils/unixccompiler.py", line 205, in link
      raise LinkError, msg
  distutils.errors.LinkError: Command "clang /private/var/folders/r2/zwnv7zsd4bd99mqkn4mhqxn800034l/T/nix-build-python2.7-pysparse-1.1.1-dev.drv-0/tmpsvlr5e/private/var/folders/r2/zwnv7zsd4bd99mqkn4mhqxn800034l/T/nix-build-python2.7-pysparse-1.1.1-dev.drv-0/tmpsvlr5e/source.o -L/usr/lib -lblas -o /private/var/folders/r2/zwnv7zsd4bd99mqkn4mhqxn800034l/T/nix-build-python2.7-pysparse-1.1.1-dev.drv-0/tmpsvlr5e/a.out" failed with exit status 1
```
