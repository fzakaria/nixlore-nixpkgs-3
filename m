From: "glaebhoerl" <glaebhoerl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ycmd fails to work with Atom you-complete-me plugin due to wrapper script
Date: Thu, 31 Mar 2016 20:15:39 +0000
Message-ID: <14349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14349
X-GitHub-Login: glaebhoerl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info

To make sure that we are on the same page:
- Kernel: `Linux szamito 3.18.24 #1-NixOS SMP Thu Jan 1 00:00:01 UTC 1970 x86_64 GNU/Linux`
- System: `15.09.git.45128deM (Dingo)`
- Nix version: `nix-env (Nix) 1.10`
- Nixpkgs version: `"15.09.1177.f8a795e"`
## Describe your issue here

I installed atom and ycmd, and the you-complete-me plugin for Atom, but none of the YCM functionality in Atom seems to work.
### Expected result

It works.
### Actual result

It doesn't.
### Steps to reproduce

`nix-env -i ycmd atom`
Install you-complete-me from Atom's package manager.
Set the ycmd path in the plugin's settings appropriately (`/home/glaebhoerl/.nix-profile/lib/ycmd` in my case)
Open a C/C++ source file, right click on something, try (e.g.) "GoToDeclaration" from the "YouCompleteMe" submenu
(nothing happens)

---

Boilerplate out of the way!

The above commands all say 15.09, but I installed ycmd and atom from the 16.03 beta channel. `atom-1.5.3`, `ycmd-2016-01-12`, you-complete-me plugin is 0.7.4.

Running Atom in Dev Mode, if we try anything from the YouCompleteMe submenu, we see this in the debug console:

![you-complete-me-python](https://cloud.githubusercontent.com/assets/1216629/14189232/7ff23d94-f78c-11e5-80d0-f412800f4c62.png)

Looking at that `__main__.py` file, we see that it contains:

``` bash
#! /nix/store/w6rc026a5kw9zyvvapqq6li157ckvwq7-bash-4.3-p42/bin/bash -e
export PYTHONPATH=/nix/store/9jlki3pyyxxlldsdj2zr2d5y637lfr8r-python2.7-waitress-0.8.9/lib/python2.7/site-packages:/nix/store/jzq8nbp1z182kxz3vyj51p2qki2s1vdq-python2.7-frozendict-0.5/lib/python2.7/site-packages:/nix/store/7h43ls1ixp0s1vhbdjjm44dvdkaggmlk-python2.7-bottle-0.12.8/lib/python2.7/site-packages${PYTHONPATH:+:}$PYTHONPATH
exec -a "$0" /nix/store/f91xrlqmby1sb0c3jsqbycmf19sk4nja-ycmd-2016-01-12/lib/ycmd/ycmd/.__main__.py-wrapped "${extraFlagsArray[@]}" "$@"
```

It's actually a bash script! Which Nix created to setup `PYTHONPATH` before invoking the _real_ `__main__.py` from `ycmd`. And the syntax error is presumably because Atom/YCM are trying to execute it as a python script.

We can verify this by looking at the [source for the you-complete-me plugin](https://github.com/Qusic/atom-youcompleteme/blob/9c856557ff7acc16777bdf782f547777cf7d6b4d/lib/handler.coffee#L60-L64):

``` coffee
  startServer = (optionsFile) -> new Promise (fulfill, reject) ->
    ycmdProcess = new BufferedProcess
      command: atom.config.get 'you-complete-me.pythonExecutable'
      args: [
        path.resolve atom.config.get('you-complete-me.ycmdPath'), 'ycmd'
```

But I'm not sure where or how this should be fixed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14349
