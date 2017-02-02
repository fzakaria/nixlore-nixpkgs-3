From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-tweak-tool: trick autoconf into using python2
Date: Thu, 02 Feb 2017 21:49:45 +0000
Message-ID: <22370.c277095203@nixpkgs.nixlore.dev>
In-Reply-To: <22370@nixpkgs.nixlore.dev>
References: <22370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22370#issuecomment-277095203
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I didn't know that you could set the Python interpreter using just a derivation attribute.

Unfortunately it doesn't work.  With `PYTHON = python.python.interpreter` (using the `python` which is let-bound), `autoconf` finds the correct Python version:
```
% nix-build --expr 'with import <nixpkgs> {}; callPackage ./default.nix {}' --keep-failed
--- snip ---
checking whether /nix/store/2sw5h60dms3ym4nasg4vldv2rn2m5swl-python-2.7.13/bin/python2.7 version is >= 2.6... yes
checking for /nix/store/2sw5h60dms3ym4nasg4vldv2rn2m5swl-python-2.7.13/bin/python2.7 version... 2.7
checking for /nix/store/2sw5h60dms3ym4nasg4vldv2rn2m5swl-python-2.7.13/bin/python2.7 platform... linux2
checking for /nix/store/2sw5h60dms3ym4nasg4vldv2rn2m5swl-python-2.7.13/bin/python2.7 script directory...${prefix}/lib/python2.7/site-packages
checking for /nix/store/2sw5h60dms3ym4nasg4vldv2rn2m5swl-python-2.7.13/bin/python2.7 extension module directory... ${exec_prefix}/lib/python2.7/site-packages
--- snip ---
```
But running it throws an error:
```
% ./result/bin/gnome-tweak-tool
Traceback (most recent call last):
  File "/nix/store/pbb0q0ki4xyvmqcqydhs7f642ggza2y4-gnome-tweak-tool-3.22.0/bin/.gnome-tweak-tool-wrapped", line 79, in <module>
    from gtweak.app import GnomeTweakTool
  File "/nix/store/pbb0q0ki4xyvmqcqydhs7f642ggza2y4-gnome-tweak-tool-3.22.0/lib/python2.7/site-packages/gtweak/app.py", line 87
    print "This does nothing. It is only a demonstration."
                                                         ^
SyntaxError: Missing parentheses in call to 'print'
```
...because the shebang is still pointing at Python 3:
```
% head -n 1 ./result/bin/.gnome-tweak-tool-wrapped
#!/nix/store/8qn95swyn4higc63c1rlaacvwkz6iaw7-python3-3.5.2/bin/python
```
So I'll leave the `preConfigure` step for now if that's OK.  I've updated the PR with a comment explaining what's going on.
