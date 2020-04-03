From: "koslambrou" <koslambrou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request : pyLODE
Date: Fri, 03 Apr 2020 18:19:32 +0000
Message-ID: <84196.c608589550@nixpkgs.nixlore.dev>
In-Reply-To: <84196@nixpkgs.nixlore.dev>
References: <84196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84196#issuecomment-608589550
X-GitHub-Login: koslambrou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My attempt at creating a derivation for pyLODE is in the following forked repository of pyLODE:
```
https://github.com/koslambrou/pyLODE
```

I had to correct wrong paths in the `setup.py` file.

I added a `shell.nix`, but I'm getting the following output when executing `nix-shell --pure`: 
```
these derivations will be built:
  /nix/store/mmwnsswp962y546mfv9lr1w8p0pzlr0x-pylode-1.9.drv
building '/nix/store/mmwnsswp962y546mfv9lr1w8p0pzlr0x-pylode-1.9.drv'...
unpacking sources
unpacking source archive /nix/store/5gzr209wqvfwb2ms3k21ybq2xcwp7dgp-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tests/test_makedocco.py
patching sources
configuring
building
usage: nix_run_setup [global_opts] cmd1 [cmd1_opts] [cmd2 [cmd2_opts] ...]
   or: nix_run_setup --help [cmd1 cmd2 ...]
   or: nix_run_setup --help-commands
   or: nix_run_setup cmd --help

error: invalid command 'bdist_wheel'
builder for '/nix/store/mmwnsswp962y546mfv9lr1w8p0pzlr0x-pylode-1.9.drv' failed with exit code 1
error: build of '/nix/store/mmwnsswp962y546mfv9lr1w8p0pzlr0x-pylode-1.9.drv' failed
```

Any ideas ?
