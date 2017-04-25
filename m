From: "4levels" <4levels@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOps deploy build fails when using +1000 keys - bash argument list too long
Date: Tue, 25 Apr 2017 12:37:12 +0000
Message-ID: <25057.c297016359@nixpkgs.nixlore.dev>
In-Reply-To: <25057@nixpkgs.nixlore.dev>
References: <25057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25057#issuecomment-297016359
X-GitHub-Login: 4levels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Domen, I added --debug to the ssh call in the file mentioned before (the __ init __ script) with the default nixops (so not the updated version with your passAsFile addition):
```
building path(s) ‘/nix/store/bmaiaw7pxawc8ndq1k9c219ma3wqjdqy-nixos-system-secure-16.09pre-git’
while setting up the build environment: executing ‘/nix/store/gabjbkwga2dhhp2wzyaxl83r8hjjfc37-bash-4.3-p48/bin/bash’: Argument list too long
builder for ‘/nix/store/61jrly4lw1yfxbyp8cvhvwaachbdnmzq-nixos-system-secure-16.09pre-git.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/c2va29jcnaja43g534kd7n56hqhsdlfr-nixops-machines.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/c2va29jcnaja43g534kd7n56hqhsdlfr-nixops-machines.drv’ failed
Traceback (most recent call last):
  File "/nix/store/pw63rhnxibm3n4wdvkyzla20n8ydjlbs-nixops-1.5/bin/..nixops-wrapped-wrapped", line 951, in <module>
    args.op()
  File "/nix/store/pw63rhnxibm3n4wdvkyzla20n8ydjlbs-nixops-1.5/bin/..nixops-wrapped-wrapped", line 379, in op_deploy
    repair=args.repair, dry_activate=args.dry_activate)
  File "/nix/store/pw63rhnxibm3n4wdvkyzla20n8ydjlbs-nixops-1.5/lib/python2.7/site-packages/nixops/deployment.py", line 989, in deploy
    self._deploy(**kwargs)
  File "/nix/store/pw63rhnxibm3n4wdvkyzla20n8ydjlbs-nixops-1.5/lib/python2.7/site-packages/nixops/deployment.py", line 957, in _deploy
    self.configs_path = self.build_configs(repair=repair, include=include, exclude=exclude)
  File "/nix/store/pw63rhnxibm3n4wdvkyzla20n8ydjlbs-nixops-1.5/lib/python2.7/site-packages/nixops/deployment.py", line 633, in build_configs
    raise Exception("unable to build all machine configurations")
Exception: unable to build all machine configurations
```
I'll add the output of the other calls in separate comments below
