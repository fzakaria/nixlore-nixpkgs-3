From: "gkleen" <gkleen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: google-chrome fails due to missing libxcb
Date: Sat, 26 Nov 2016 19:48:09 +0000
Message-ID: <20741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20741
X-GitHub-Login: gkleen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Google Chrome fails to start saying it can't find `libxcb`:
~~~
/nix/store/azrxzx4qwbsrmbh2j82brbls8k1lcsvx-google-chrome-55.0.2873.0/share/google/chrome-unstable/google-chrome-unstable: error while loading shared libraries: libxcb.so.1: cannot open shared object file: No such file or directory
~~~

### Steps to reproduce

~~~ {.bash}
nix-shell -p google-chrome-dev -I nixpkgs=https://d3g5gsiof5omrk.cloudfront.net/nixos/unstable/nixos-17.03pre95306.a24728f/nixexprs.tar.xz --run google-chrome-unstable
~~~

## Technical details

* System: `17.03pre95306.a24728f (Gorilla)`
* Nix version: `nix-env (Nix) 1.11.4`
* Nixpkgs version: `17.03pre95306.a24728f`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20741
