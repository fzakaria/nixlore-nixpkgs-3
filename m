From: "vanschelven" <vanschelven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pdfcrop, contained in texlive's collection-binextra misses a runtime dependency to ghostscript
Date: Sat, 19 Aug 2017 19:17:17 +0000
Message-ID: <28411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28411
X-GitHub-Login: vanschelven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is possible to install the executable `pdfcrop`, which depends on `ghostscript`, without installing `ghostscript`.

To add `pdfcrop` to my system, I added the following to my `/etc/nixos/configuration.nix`:
```
  environment.systemPackages = [
    # ... packages removed for brevity ...

    (pkgs.texlive.combine {                                                                                                                                                          
      inherit (pkgs.texlive) collection-binextra;
    })

    # ...  more packages

  ];
```
I then ran `pdfcrop`:
```
$ pdfcrop eelco-nixos-phd.pdf 
PDFCROP 1.38, 2012/11/02 - Copyright (c) 2002-2012 by Heiko Oberdiek.
!!! Error: Ghostscript exited with error code 127!
```
Adding `pkgs.ghostscript` to the list of system packages resolves the above problem.

As I understand it, this is a bug in the nixos packaging. In particular, the runtime dependency of the `pdfcrop` utility on `ghostscript` should somehow be expressed.

Feel free to correct me if it isn't a bug.

## Technical details
```
$ nixos-version 
17.03.1316.412b0a17aa (Gorilla)
$ nix-env --version
nix-env (Nix) 1.11.10
$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"17.03.1316.412b0a17aa"
$ grep build-use-sandbox /etc/nix/nix.conf
build-use-sandbox = false
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28411
