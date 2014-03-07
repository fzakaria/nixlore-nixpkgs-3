From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] renpy: update to 6.17.3
Date: Fri, 07 Mar 2014 12:05:05 +0000
Message-ID: <1839.c37018341@nixpkgs.nixlore.dev>
In-Reply-To: <1839@nixpkgs.nixlore.dev>
References: <1839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1839#issuecomment-37018341
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get following error running renpy:

```
[ielectric@nixos:~/nixpkgs]$ /nix/store/x9mmynwj74h3v45rfwb9yrqjmnz7znrz-renpy-6.17.3/bin/renpy

Full traceback:
  File "/nix/store/x9mmynwj74h3v45rfwb9yrqjmnz7znrz-renpy-6.17.3/share/renpy/renpy/bootstrap.py", line 286, in bootstrap
    renpy.main.main()
  File "/nix/store/x9mmynwj74h3v45rfwb9yrqjmnz7znrz-renpy-6.17.3/share/renpy/renpy/main.py", line 227, in main
    renpy.game.script.load_script() # sets renpy.game.script.
  File "/nix/store/x9mmynwj74h3v45rfwb9yrqjmnz7znrz-renpy-6.17.3/share/renpy/renpy/script.py", line 177, in load_script
    self.load_appropriate_file(".rpyc", ".rpy", dir, fn, initcode)
  File "/nix/store/x9mmynwj74h3v45rfwb9yrqjmnz7znrz-renpy-6.17.3/share/renpy/renpy/script.py", line 449, in load_appropriate_file
    if not self.load_file(dir, fn + source, initcode):
  File "/nix/store/x9mmynwj74h3v45rfwb9yrqjmnz7znrz-renpy-6.17.3/share/renpy/renpy/script.py", line 320, in load_file
    self.finish_load(stmts, initcode)
  File "/nix/store/x9mmynwj74h3v45rfwb9yrqjmnz7znrz-renpy-6.17.3/share/renpy/renpy/script.py", line 392, in finish_load
    node.filename, node.linenumber))
ScriptError: Name u'_console' is defined twice: at renpy/common/00console.rpy:601 and renpy/common/00console.rpy:601.

While parsing /nix/store/x9mmynwj74h3v45rfwb9yrqjmnz7znrz-renpy-6.17.3/share/renpy/renpy/common/00console.rpy.
ScriptError: Name u'_console' is defined twice: at renpy/common/00console.rpy:601 and renpy/common/00console.rpy:601.
```
