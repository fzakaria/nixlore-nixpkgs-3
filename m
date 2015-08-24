From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texLiveLatexXColor (and thus texLiveBeamer and texLiveFull) fail to build
Date: Mon, 24 Aug 2015 19:13:00 +0000
Message-ID: <9318.c134344562@nixpkgs.nixlore.dev>
In-Reply-To: <9318@nixpkgs.nixlore.dev>
References: <9318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9318#issuecomment-134344562
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done some more digging, and the issue actually appears to be in the base texLive package (i.e. texLive/default.nix), in the call to updmap-sys. An error here causes the texmf-var/web2c directory to never be populated. Since texlive-core is a dependency of the xcolor package, that is where xcolor should be finding latex.fmt.

More specifically, "an error here" means that this line

```
    HOME=. PATH=$PATH:$out/bin updmap-sys --syncwithtrees
```

asks a y/N question of whether it should proceed despite some missing files. It takes the default N answer, does nothing and exits with exit code 0.

changing it to

```
    yes | HOME=. PATH=$PATH:$out/bin updmap-sys --syncwithtrees
```

causes it to generate web2c, but then exit with non-zero exit code. Changing it to

```
     yes | HOME=. PATH=$PATH:$out/bin updmap-sys --syncwithtrees || echo $?
```

seems to do the trick, although I'm waiting on my download of texlive-extra to be sure that everything builds and runs correctly.

As a note, it's quite possible that chroot builds are related - if you build this while still having an old version on your system, I suspect that `kpathsea` may scan your filesystem and dig up the old version, leading to a successful build.
