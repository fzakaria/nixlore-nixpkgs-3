From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document updating the packages in TeXLive
Date: Sat, 16 Apr 2016 06:15:13 +0000
Message-ID: <13736.c210745189@nixpkgs.nixlore.dev>
In-Reply-To: <13736@nixpkgs.nixlore.dev>
References: <13736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13736#issuecomment-210745189
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's wrong with metafont? It _was_ illustration of the later part of that issue, but I hoped it should be OK now for the basic packages, e.g.:

```
$ nix-build -E 'with import ./. {}; lib.head texlive.metafont.pkgs'
these derivations will be built:
  /nix/store/2bkbbkfn3xarlzswmngw1r0bxjinckbq-texlive-metafont-2.7182818.drv
these paths will be fetched (0.03 MiB download, 0.03 MiB unpacked):
  /nix/store/z641fmfs4q0vym2av7p9dbfnawd4yhal-metafont.tar.xz
fetching path ‘/nix/store/z641fmfs4q0vym2av7p9dbfnawd4yhal-metafont.tar.xz’...

*** Downloading ‘http://cache.nixos.org/nar/1dvb54lqc8hxfwf819lql8qg7srgs8zc0dp3003qfxivgr8wbwlb.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/z641fmfs4q0vym2av7p9dbfnawd4yhal-metafont.tar.xz’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 33668  100 33668    0     0  76877      0 --:--:-- --:--:-- --:--:-- 77043

building path(s) ‘/nix/store/qgb63jpxizvajyzng0c79adfbh9ljjiv-texlive-metafont-2.7182818’
warning: you did not specify ‘--add-root’; the result might be removed by the garbage collector
/nix/store/qgb63jpxizvajyzng0c79adfbh9ljjiv-texlive-metafont-2.7182818
```
