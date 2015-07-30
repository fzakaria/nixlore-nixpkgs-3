From: "cheecheeo" <cheecheeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] entr: init at 3.2
Date: Thu, 30 Jul 2015 00:44:02 +0000
Message-ID: <8937.c126142117@nixpkgs.nixlore.dev>
In-Reply-To: <8937@nixpkgs.nixlore.dev>
References: <8937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8937#issuecomment-126142117
X-GitHub-Login: cheecheeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nckx which version of nix-env are you using?

Here's a trace of my install:

```
% nix-env --file $NIXPKGS -iA entr                      
replacing old ‘entr-3.2’
installing ‘entr-3.2’
these derivations will be built:
  /nix/store/7hczi8nsadmvhxgrc70260939g3ahwb4-entr-3.2.drv
building path(s) ‘/nix/store/75nxq1331vq8p3qz64d2f8gp9vikg32p-entr-3.2’
unpacking sources
unpacking source archive /nix/store/3lk99wl6jakdva24c8h5lrd1vsycxfhd-entr-3.2.tar.gz
source root is eradman-entr-c20e34ec153a
patching sources
configuring
configure flags:  
cp ./Makefile.linux Makefile
building
make flags: SHELL=/nix/store/dbxpkswwc7rh6g1iy6dwqklzw39hihb1-bash-4.3-p33/bin/bash    
gcc  -D_GNU_SOURCE -D_LINUX_PORT -Imissing missing/strlcpy.c missing/kqueue_inotify.c entr.c -o entr 
running tests
check flags: SHELL=/nix/store/dbxpkswwc7rh6g1iy6dwqklzw39hihb1-bash-4.3-p33/bin/bash    
gcc  -D_GNU_SOURCE -D_LINUX_PORT -Imissing missing/strlcpy.c missing/kqueue_inotify.c entr_spec.c -o entr_spec 
Running unit tests
19 of 19 tests PASSED
installing
install flags: install SHELL=/nix/store/dbxpkswwc7rh6g1iy6dwqklzw39hihb1-bash-4.3-p33/bin/bash   PREFIX=$(out) 
install entr /nix/store/75nxq1331vq8p3qz64d2f8gp9vikg32p-entr-3.2/bin
install -m 644 entr.1 /nix/store/75nxq1331vq8p3qz64d2f8gp9vikg32p-entr-3.2/share/man/man1
post-installation fixup
patching ELF executables and libraries in /nix/store/75nxq1331vq8p3qz64d2f8gp9vikg32p-entr-3.2
/nix/store/75nxq1331vq8p3qz64d2f8gp9vikg32p-entr-3.2/bin/entr
gzipping man pages in /nix/store/75nxq1331vq8p3qz64d2f8gp9vikg32p-entr-3.2
stripping (with flags -S) in /nix/store/75nxq1331vq8p3qz64d2f8gp9vikg32p-entr-3.2/bin 
patching script interpreter paths in /nix/store/75nxq1331vq8p3qz64d2f8gp9vikg32p-entr-3.2
building path(s) ‘/nix/store/6iq7pvxy81i0qb5d4y1g7jb38a7nbin2-user-environment’
created 4155 symlinks in user environment

% type entr
entr is /home/jchee/.nix-profile/bin/entr
```

and my nix version:

```
% nix-env --version
nix-env (Nix) 1.9
```

The only other noticeable thing I notice is the differing versions of `bash`.
