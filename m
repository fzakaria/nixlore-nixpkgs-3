From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sudo nix-channel --update fails on recent unstable-channel
Date: Sun, 14 Jun 2015 15:47:05 +0000
Message-ID: <7669.c111842317@nixpkgs.nixlore.dev>
In-Reply-To: <7669@nixpkgs.nixlore.dev>
References: <7669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7669#issuecomment-111842317
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As opposed to via sudo?  Same outcome (also after clearing /nix/var/nix/channel-cache):

```
[root@othala:/home/twey]# nix-channel --update
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  5724  100  5724    0     0  38.1M      0 --:--:-- --:--:-- --:--:-- 38.1M
these derivations will be built:
  /nix/store/aba411gcwjqcb0gk8r5n2fvh5pv723vf-nixos-15.06pre64030.e1af50c.drv
building path(s) ‘/nix/store/r9qkkfiknfa7ksw1lladbx0kywjcqaz7-nixos-15.06pre64030.e1af50c’
bzip2: (stdin) is not a bzip2 file.
/nix/store/blyc5sprbm85ph2fmksyhrqislp9j0im-gnutar-1.28/bin/tar: This does not look like a tar archive
/nix/store/blyc5sprbm85ph2fmksyhrqislp9j0im-gnutar-1.28/bin/tar: Exiting with failure status due to previous errors
builder for ‘/nix/store/aba411gcwjqcb0gk8r5n2fvh5pv723vf-nixos-15.06pre64030.e1af50c.drv’ failed with exit code 2
error: build of ‘/nix/store/aba411gcwjqcb0gk8r5n2fvh5pv723vf-nixos-15.06pre64030.e1af50c.drv’ failed
downloading Nix expressions from ‘https://nixos.org/releases/nixos/unstable/nixos-15.06pre64030.e1af50c//nixexprs.tar.xz’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 5535k  100 5535k    0     0  2226k      0  0:00:02  0:00:02 --:--:-- 2227k
unpacking channels...
```
