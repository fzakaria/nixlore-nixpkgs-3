From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeWrapper: quote variables
Date: Sat, 11 Nov 2017 01:52:36 +0000
Message-ID: <31497.c343631193@nixpkgs.nixlore.dev>
In-Reply-To: <31497@nixpkgs.nixlore.dev>
References: <31497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31497#issuecomment-343631193
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This swaps no quoting for approximately correct quoting. Please do not add double quotes, use `"${value@Q}"` and `"${separator@Q}"` instead of `$value` and `$separator`. The result will look like this:
```
export NIX_CFLAGS_COMPILE='-isystem /nix/store/3cv0q9g9zyg5alzzz6072rhdmvzhk5yy-cuda-floatn.h/include'${NIX_CFLAGS_COMPILE:+' '}$NIX_CFLAGS_COMPILE
```
