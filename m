From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kernel: enableParallelBuilding now effective
Date: Tue, 21 Nov 2017 07:43:33 +0000
Message-ID: <31887.c345943072@nixpkgs.nixlore.dev>
In-Reply-To: <31887@nixpkgs.nixlore.dev>
References: <31887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31887#issuecomment-345943072
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't set it but previously it was using only -j1. Do you mean that if nix.buildCores is not set in configuration.nix, nixos assumes -j1 ? 
I never paid attention before but it got really annoying with the kernel recompilations.

Seems confirmed with 
```
if [ -z "${NIX_BUILD_CORES:-}" ]; then
  NIX_BUILD_CORES="1"
elif [ "$NIX_BUILD_CORES" -le 0 ]; then
  NIX_BUILD_CORES=$(nproc 2>/dev/null || true)
  if expr >/dev/null 2>&1 "$NIX_BUILD_CORES" : "^[0-9][0-9]*$"; then
    :
  else
    NIX_BUILD_CORES="1"
  fi
fi
```

I didn't check further because the pb looked similar to https://github.com/NixOS/nixpkgs/issues/25208
Let s try with buildCores ;)
