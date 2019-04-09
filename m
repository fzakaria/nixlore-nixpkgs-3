From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs-modes: replace melpa-generated with json format + updater in emacs lisp
Date: Tue, 09 Apr 2019 23:46:10 +0000
Message-ID: <59189.c481480447@nixpkgs.nixlore.dev>
In-Reply-To: <59189@nixpkgs.nixlore.dev>
References: <59189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59189#issuecomment-481480447
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a test script for timing nix-instantiate:

```sh
#!/bin/sh -ex

instantiate () {
    echo -n "Instantiated count "
    nix-instantiate -E "
      with import ./. { config = { allowBroken = true; }; };
      emacsPackagesNg.melpaPackages
    " 2>/dev/null | wc -l
}

(
    cd master
    echo "============================
          On master"
    nix-store --option keep-derivations false --gc 2>/dev/null
    time instantiate
)


(
    cd emacs-updater-elisp
    echo "============================
          On emacs-updater-elisp"
    nix-store --option keep-derivations false --gc 2>/dev/null
    time instantiate
)
```

the output on my machine is

```
============================================
          On master
12224 store paths deleted, 51.57 MiB freed
Instantiated count 4060

real    0m16.480s
user    0m4.346s
sys     0m0.331s
============================================
          On emacs-updater-elisp
12042 store paths deleted, 51.11 MiB freed
Instantiated count 4118

real    0m17.428s
user    0m4.518s
sys     0m0.363s
```
So it seems, we are a little bit slower, but times on my machine fluctuate heavily (15-25 seconds)
Differences in package count are due to this updater emitting broken packages as well.
