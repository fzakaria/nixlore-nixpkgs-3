From: "shmish111" <shmish111@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: idris on mac needs some additions in the wrapper
Date: Thu, 27 Dec 2018 02:29:41 +0000
Message-ID: <52796.c450058558@nixpkgs.nixlore.dev>
In-Reply-To: <52796@nixpkgs.nixlore.dev>
References: <52796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52796#issuecomment-450058558
X-GitHub-Login: shmish111
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just confirming, the following doesn't work unless I also `export NIX_x86_64_apple_darwin_CFLAGS_LINK="-L/nix/store/ac3ldds9ph2wka4lbwcb1q1glfcxx7sh-gmp-6.1.2/lib"`

```
[nix-shell:~/personal/idris/tdd]$ cat /nix/store/48kz7kcz04rbraqzmd90fyk2k81i5j4x-idris-1.3.1/bin/.idris-wrapped_
#! /nix/store/d17wv4vygfh3rxlwz44cybjbl1yhbcy1-bash-4.4-p23/bin/bash -e
export IDRIS_CC=${IDRIS_CC:-/nix/store/vcgm727r50w7mwy7fxmswhq4ffj2qqf0-clang-wrapper-5.0.2/bin/cc}
export LD_LIBRARY_PATH=$LD_LIBRARY_PATH${LD_LIBRARY_PATH:+':'}'/nix/store/ac3ldds9ph2wka4lbwcb1q1glfcxx7sh-gmp-6.1.2/lib'
exec -a "$0" "/nix/store/yfk8bc2znd4p3pz4jxs1gs2mvgkrc81k-idris-1.3.1/bin/.idris-wrapped"  "${extraFlagsArray[@]}" "$@"
```
