From: "igsha" <igsha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: texlive-new: mktextfm: mf command not found
Date: Sat, 13 Aug 2016 17:53:01 +0000
Message-ID: <17717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17717
X-GitHub-Login: igsha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`mktextfm` cannot work because of absence of `mf` command:

``` bash
nix-shell:~/nixpkgs]$ mktextfm wnr14
mktextfm: Running mf \mode:=ljfour; mag:=1; nonstopmode; input wnr14
/nix/store/gvn5jvzywdalf9vxhi89yx8cgywqi8ag-texlive-bin-2015/bin/mktextfm: line 104: mf: command not found
```
### Steps to reproduce

``` bash
[20:45] igor@igor-pc nixpkgs (master) $ nix-shell -I nixpkgs=~/nixpkgs/ -Q -p texlive.combined.scheme-full --pure

[nix-shell:~/nixpkgs]$ mktextfm 
/nix/store/gvn5jvzywdalf9vxhi89yx8cgywqi8ag-texlive-bin-2015/bin/mktextfm: Missing argument(s).
Try `mktextfm --help' for more information.

[nix-shell:~/nixpkgs]$                                                                                                                                                                                                                      [nix-shell:~/nixpkgs]$ mktextfm wnr14
mktextfm: Running mf \mode:=ljfour; mag:=1; nonstopmode; input wnr14
/nix/store/gvn5jvzywdalf9vxhi89yx8cgywqi8ag-texlive-bin-2015/bin/mktextfm: line 104: mf: command not found
grep: wnr14.log: No such file or directory
mktextfm: `mf \mode:=ljfour; mag:=1; nonstopmode; input wnr14' failed to make wnr14.tfm.

[nix-shell:~/nixpkgs]$
```

However, `mktextfm` works fine with `metafont`:

``` bash
[20:47] igor@igor-pc nixpkgs (master) $ nix-shell -Q -E 'with import /home/igor/nixpkgs { }; runCommand "dummy" { buildInputs = [ (texlive.combine { inherit (texlive) scheme-full metafont; }) ]; } ""' --pure

[nix-shell:~/nixpkgs]$ mktextfm wnr14
mktextfm: Running mf-nowin -progname=mf \mode:=ljfour; mag:=1; nonstopmode; input wnr14
This is METAFONT, Version 2.7182818 (Web2C 2015/NixOS.org) (preloaded base=mf)

(/home/igor/.texlive2014/texmf-var/fonts/source/lh/lh-ot2/wnr14.mf
(/nix/store/sf01qa4yvigrqw206c25397w4y3vh6pk-texlive-combined-2015/share/texmf/
fonts/source/lh/base/fikparm.mf
(/nix/store/sf01qa4yvigrqw206c25397w4y3vh6pk-texlive-combined-2015/share/texmf/
fonts/source/public/cm/cmbase.mf)
(/nix/store/sf01qa4yvigrqw206c25397w4y3vh6pk-texlive-combined-2015/share/texmf/
fonts/source/lh/base/lcyrbeg.mf)
...
(/nix/store/sf01qa4yvigrqw206c25397w4y3vh6pk-texlive-combined-2015/share/texmf/
fonts/source/lh/lh-ot2/wnliker.mf) ) ) )
Font metrics written on wnr14.tfm.
Output written on wnr14.600gf (128 characters, 35564 bytes).
Transcript written on wnr14.log.
mktextfm: /home/igor/.texlive2014/texmf-var/fonts/tfm/lh/lh-ot2/wnr14.tfm: successfully generated.
/home/igor/.texlive2014/texmf-var/fonts/tfm/lh/lh-ot2/wnr14.tfm

[nix-shell:~/nixpkgs]$
```
## Technical details
- System: NixOS: `16.09pre88185.52a875f (Flounder)`
- Nix version: `nix-env (Nix) 1.11.2`
- Nixpkgs version: `16.09pre88185.52a875f` and `16.09.git.a18abd2M`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17717
