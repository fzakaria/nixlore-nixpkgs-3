From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libinput binaries are non-functional (missing python/evdev?)
Date: Wed, 08 Jul 2020 15:05:18 +0000
Message-ID: <48252.c655576780@nixpkgs.nixlore.dev>
In-Reply-To: <48252@nixpkgs.nixlore.dev>
References: <48252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48252#issuecomment-655576780
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would say here your problem is you are defining python twice, and the first one without packages is first in path. Also `nix-shell` does not actually set `LD_LIBRARY_PATH` so `dlopen` will not see it. The following works in this case.

```
nix-shell -I nixpkgs=$PWD -p libinput "python3.withPackages(ps: with ps; [libevdev pyudev])" --run "sudo env LD_LIBRARY_PATH=$(nix-build -A libevdev --no-out-link)/lib libinput measure touchpad-pressure"
```

Of course that is only because https://github.com/NixOS/nixpkgs/commit/de14f0c6e1247aa48b0d77c4a3390a61e020bebf removed Python from `buildInputs`, so the shebang is `/usr/bin/env python3`. If it were processed by `patchShebangsAuto`, you would need to muck with `PYTHONPATH`:

```
nix-shell -I nixpkgs=$PWD -p libinput python3 python3.pkgs.libevdev python3.pkgs.pyudev --run "sudo --preserve-env=PYTHONPATH env LD_LIBRARY_PATH="$(nix-build -A libevdev --no-out-link)/lib" libinput measure touchpad-pressure"
```

And if some wrapper actually sealed the environment variable (usually wrappers just  `--prefix` them but, ocassionally, they use `--set`) you would have no other choice than modify the package – either using `overrideAttrs` or directly editing the expression in your copy of nixpkgs. The latter is what I did when testing the fix, since it is more convenient than trying to add the dependencies as command line arguments.
