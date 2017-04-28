From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-env fails any non-cache download for local build over TLS
Date: Fri, 28 Apr 2017 13:28:06 +0000
Message-ID: <25287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25287
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Since a few months, when I try to build something from a local checkout of nixpkgs on my laptop with nix-env, I get a consistent curl failure [ curl: (35) SSL connect error ] on anything outside of the cache. 

A nix-prefetch-url of the same URL does work, but when use nix-env again it often fails *again* even though the right file with the right SHA256 is in the stor. It seems to consistently fail at last in the common case of a GitHub repo - even though it seems like a tar is downloaded, the store having that tar is not working out as I'd expect. 

### Steps to reproduce

E.g.:
nix-env -f ./ -iA bfg
installing ‘bfg-repo-cleaner-1.12.15’
these derivations will be built:
  /nix/store/n9j333lnnxsix0x85knmknd9sl76j1m6-bfg-repo-cleaner-v1.12.15-src.drv
  /nix/store/qhf5pq2iib3336k08aqvgzhsrkjrqcqi-bfg-repo-cleaner-1.12.15.drv
these paths will be fetched (53.97 MiB download, 63.36 MiB unpacked):
  /nix/store/65fgdxymgvi4qzhs2vyhkinzvwrc15fy-sbt-0.13.15
fetching path ‘/nix/store/65fgdxymgvi4qzhs2vyhkinzvwrc15fy-sbt-0.13.15’...
building path(s) ‘/nix/store/wa341qg4014fjwfavw12mmy7w6warmcb-bfg-repo-cleaner-v1.12.15-src’

*** Downloading ‘https://cache.nixos.org/nar/0aa03haica572aw1n2k2izcgzm6md23wkvb7nhq75zvvxzpq6fdp.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/65fgdxymgvi4qzhs2vyhkinzvwrc15fy-sbt-0.13.15’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0

trying https://github.com/rtyley/bfg-repo-cleaner/archive/v1.12.15.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (35) SSL connect error
error: cannot download bfg-repo-cleaner-v1.12.15-src from any mirror

Now I download the URI shown with nix-prefetch-url, which works:

nix-prefetch-url https://github.com/rtyley/bfg-repo-cleaner/archive/v1.12.15.tar.gz
downloading ‘https://github.com/rtyley/bfg-repo-cleaner/archive/v1.12.15.tar.gz’... [0/0 KiB, 0.0 KiB/s]
path is ‘/nix/store/sjwzkifmzc8pkvxbha0jbwpxna20amna-v1.12.15.tar.gz’
09lqd56sby1gi25d5dgwx1gd9ml5yr8rmmhzxyncn717sii9b3nv

But then, when I try nix-env -f ./ -iA bfg again:

trying https://github.com/rtyley/bfg-repo-cleaner/archive/v1.12.15.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (35) SSL connect error
error: cannot download bfg-repo-cleaner-v1.12.15-src from any mirror
builder for ‘/nix/store/n9j333lnnxsix0x85knmknd9sl76j1m6-bfg-repo-cleaner-v1.12.15-src.drv’ failed with exit code 1
killing process 1121

## Technical details

* System: 17.03.904.645137cdc9 (Gorilla)
* Nix version:  nix-env (Nix) 1.11.8
* Nixpkgs version: 17.03.1051.090ffd5fab

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25287
