From: "bugaev" <bugaev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Asymptote runtime problem in "three" module
Date: Wed, 01 Nov 2017 21:46:25 +0000
Message-ID: <31097.c341252916@nixpkgs.nixlore.dev>
In-Reply-To: <31097@nixpkgs.nixlore.dev>
References: <31097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31097#issuecomment-341252916
X-GitHub-Login: bugaev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c:

First, thank you for suggesting `-offscreen`! I managed to produce my `test.eps`.

Second, I upgraded the system (`nix-channel --update nixos` and `time nixos-rebuild switch`) and tried again. Details about my new system are at the bottom.
`nix-shell --pure -p asymptote --run "asy -vvvv test.asy"`

I still have the run-time error:

    libGL error: unable to load driver: swrast_dri.so
    libGL error: failed to load driver: swrast
    freeglut (asy):  ERROR:  Internal error <FBConfig with necessary capabilities not found> in function fgOpenWindow

The last line seems like a consequence of the first two.

My `glxgears` is working fine.

## Technical details
* System: NixOS 18.03pre118631.66b63d2f5a (Impala)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: 18.03pre118631.66b63d2f5a
* Sandboxing enabled: no
