From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: determinism of the interpreters and bytecode (pyc) files
Date: Thu, 09 Feb 2017 14:21:26 +0000
Message-ID: <22570.c278654438@nixpkgs.nixlore.dev>
In-Reply-To: <22570@nixpkgs.nixlore.dev>
References: <22570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22570#issuecomment-278654438
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#22585 is incomplete; there appears to be another codepath that can write mtimes to the compiled files.  Adding the following substituteInPlace fixes it:

```
    substituteInPlace "Lib/importlib/_bootstrap_external.py" --replace "source_mtime = int(st['mtime'])" "source_mtime = 1"
```

Unfortunately, this is not based on DETERMINISTIC_BUILD; this change is in a bootstrapping file, so getting at the environment is non-trivial.  But it does fix nearly the rest of the nondeterminism; running with an additional convenience patch to check the timestamps:
```
    substituteInPlace "Lib/importlib/_bootstrap_external.py" --replace "message = 'bytecode is stale for {!r}'.format(name)" "message = 'bytecode is stale for {!r}: {!r} vs {!r}'.format(name, _r_long(raw_timestamp), source_mtime)"
```
I get the following:
```
edanaher@chileh:~/nixpkgs$ time NIX_PATH=nixpkgs=/home/edanaher/nixpkgs:nixos-config=/etc/nixos/configuration.nix:/nix/var/nix/profiles/per-user/root/channels nix-shell -p python35Packages.neovim-remote -p strace
 --run 'strace python -vvv -s 1024 -c "" 2>&1 | grep "EROFS\|stale"'
open("/nix/store/m67irg2n09g66pxnimljlnlvl1pxpfg2-python3.5-setuptools-30.2.0/lib/python3.5/site-packages/__pycache__/site.cpython-35.pyc.140711294959064", O_WRONLY|O_CREAT|O_EXCL|O_CLOEXEC, 0644) = -1 EROFS (Rea
d-only file system)
# bytecode is stale for 'site': 1486649480 vs 1
open("/nix/store/2fabkzmyxq0haqc8xzgdnv0hgdr99vdx-python3-3.5.2/lib/python3.5/__pycache__/_sysconfigdata.cpython-35.pyc.140711151814336", O_WRONLY|O_CREAT|O_EXCL|O_CLOEXEC, 0644) = -1 EROFS (Read-only file system
)
```
So for some reason site is still getting the timestamp wrong and breaking determinism; I'm not sure what's up with the attempted write to sysconfigdate.
