From: "siscia" <siscia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc-iconv does not build using a custom store location
Date: Fri, 11 Oct 2019 08:25:35 +0000
Message-ID: <70856.c540967817@nixpkgs.nixlore.dev>
In-Reply-To: <70856@nixpkgs.nixlore.dev>
References: <70856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70856#issuecomment-540967817
X-GitHub-Login: siscia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi!

Yes I can definitely, but you can do it as well using the docker images mentioned above!

```
$ nix-shell /cvmfs/packages.redbeardlab.com/nix/store/fa010zi44ghgaksx32bzginmipplka82-glibc-iconv-2.27.drv --run 'echo $buildCommandPath'
warning: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I), at (string):1:9; will use bash from your environment
/tmp/nix-shell-16-0/.attr-0
$ cat /tmp/nix-shell-16-0/.attr-0
mkdir -p $out/include
ln -sv /cvmfs/packages.redbeardlab.com/nix/store/b6qgg8bag7cn1yn4dnhn30svi1p3gzr3-glibc-2.27-dev/include/iconv.h $out/include
$ cat /tmp/nix-shell-16-0/rc 
[ -n "$PS1" ] && [ -e ~/.bashrc ] && source ~/.bashrc; p=$PATH; dontAddDisableDepTrack=1; [ -e $stdenv/setup ] && source $stdenv/setup; PATH=$PATH:$p; unset p; PATH=".:$PATH"; SHELL=bash; set +e; [ -n "$PS1" ] && PS1='\n\[\033[1;32m\][nix-shell:\w]\$\[\033[0m\] '; if [ "$(type -t runHook)" = function ]; then runHook shellHook; fi; unset NIX_ENFORCE_PURITY; shopt -u nullglob; unset TZ; echo $buildCommandPath
```
