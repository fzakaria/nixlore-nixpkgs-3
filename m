From: "wavewave" <wavewave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdk-pixbuf setup hook writes to $out
Date: Sat, 12 Jul 2014 17:23:54 +0000
Message-ID: <2115.c48818409@nixpkgs.nixlore.dev>
In-Reply-To: <2115@nixpkgs.nixlore.dev>
References: <2115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2115#issuecomment-48818409
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any update on this issue? I think after this commit, I always have the following message when running some load-env-... environment (made from myEnvFun) using gtk. It doesn't do any harm, but this looks bad. I reproduce this problem on NixOS system and non NixOS (using nix and nixpkgs on linux and darwin).

```
wavewave@dell605:~$ load-env-hoodle-ghc763 
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
/nix/store/jhdr4jykasfdgixch3md72xc00fi0989-gdk-pixbuf-2.30.6/nix-support/setup-hook: line 11: /lib/gdk-pixbuf-loaders-2.0//loaders.cache: No such file or directory
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
env-hoodle-ghc763 loaded
```
