From: "christianlask" <christianlask@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sudo nix-channel --update fails on recent unstable-channel
Date: Mon, 15 Jun 2015 10:00:24 +0000
Message-ID: <7669.c112003029@nixpkgs.nixlore.dev>
In-Reply-To: <7669@nixpkgs.nixlore.dev>
References: <7669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7669#issuecomment-112003029
X-GitHub-Login: christianlask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this. 

``` sh
~ » sudo nix-channel --update nixos
[sudo] password for hiberno: 
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  3157  100  3157    0     0  10.3M      0 --:--:-- --:--:-- --:--:-- 10.3M
these derivations will be built:
  /nix/store/z11rma1jxq8fdxlc29ajycbncr8215ma-nixos-15.06pre63074.6276eba.drv
building path(s) ‘/nix/store/yl34z2cvazccm8r4syrdx1bbysim14y6-nixos-15.06pre63074.6276eba’
bzip2: (stdin) is not a bzip2 file.
/nix/store/blyc5sprbm85ph2fmksyhrqislp9j0im-gnutar-1.28/bin/tar: This does not look like a tar archive
/nix/store/blyc5sprbm85ph2fmksyhrqislp9j0im-gnutar-1.28/bin/tar: Exiting with failure status due to previous errors
builder for ‘/nix/store/z11rma1jxq8fdxlc29ajycbncr8215ma-nixos-15.06pre63074.6276eba.drv’ failed with exit code 2
error: build of ‘/nix/store/z11rma1jxq8fdxlc29ajycbncr8215ma-nixos-15.06pre63074.6276eba.drv’ failed
downloading Nix expressions from ‘http://nixos.org/releases/nixos/unstable-small/nixos-15.06pre63074.6276eba//nixexprs.tar.xz’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
unpacking channels...
```

I am on 

``` sh
~ » nixos-version
15.06.git.da7748a (Dingo)
```
