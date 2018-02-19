From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RDY] init gpg python bindings + Alot: 0.5.1 -> 0.7.0
Date: Mon, 19 Feb 2018 15:29:59 +0000
Message-ID: <30429.c366726393@nixpkgs.nixlore.dev>
In-Reply-To: <30429@nixpkgs.nixlore.dev>
References: <30429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30429#issuecomment-366726393
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't manage to get a wheel. Even if I could I am not sure how to write the package are the C parts 1 python part are intertwined. Any help would be greatly appreciated. My PR is a bit of a mess but basically

`nix-shell -A pythonPackages.gpg ~/nixpkgs2 --show-trace -K
unpackPhase
cd source
patchPhase
autoreconfPhase
configurePhase (with the flag     "--enable-languages=python")
cd lang/python
make all-local will build some python stuff
`
run the gpgme

I've tried to add a target `all-bdist` to build the wheels at https://github.com/teto/gpgme/commits/nix but it still fails with
```
    installing to build/bdist.linux-x86_64/wheel
    running install
    Traceback (most recent call last):
      File "nix_run_setup", line 8, in <module>
        exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
      File "setup.py", line 275, in <module>
        'Topic :: Security :: Cryptography',
      File "/nix/store/xk2drqkvcv0cabgb3hsikh5vm5mhi9qi-python-2.7.14/lib/python2.7/distutils/core.py", line 151, in setup
        dist.run_commands()
      File "/nix/store/xk2drqkvcv0cabgb3hsikh5vm5mhi9qi-python-2.7.14/lib/python2.7/distutils/dist.py", line 953, in run_commands
        self.run_command(cmd)
      File "/nix/store/xk2drqkvcv0cabgb3hsikh5vm5mhi9qi-python-2.7.14/lib/python2.7/distutils/dist.py", line 972, in run_command
        cmd_obj.run()
      File "/nix/store/6hm110mhsj9nir4sg44j74a2fnnd77zf-python2.7-wheel-0.30.0/lib/python2.7/site-packages/wheel/bdist_wheel.py", line 257, in run
        self.distinfo_dir)
      File "/nix/store/6hm110mhsj9nir4sg44j74a2fnnd77zf-python2.7-wheel-0.30.0/lib/python2.7/site-packages/wheel/bdist_wheel.py", line 393, in egg2dist
        raise ValueError(err)
    ValueError: Egg metadata expected at build/bdist.linux-x86_64/wheel/gpg-1.10.1-py2.7.egg-info but not found
    make: *** [Makefile:761: all-bdist] Error 1

```
