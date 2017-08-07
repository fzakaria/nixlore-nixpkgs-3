From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cc-wrapper: Hygiene and `set -u`
Date: Mon, 07 Aug 2017 19:56:05 +0000
Message-ID: <27672.c320763781@nixpkgs.nixlore.dev>
In-Reply-To: <27672@nixpkgs.nixlore.dev>
References: <27672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27672#issuecomment-320763781
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 It seems that this pull request broke standalone `gcc`, `ld`:
```
$ /nix/store/…-gcc-wrapper-5.4.0/bin/gcc
/nix/store/…-gcc-wrapper-5.4.0/nix-support/add-flags.sh: line 75: NIX_x86_64_unknown_linux_gnu_CFLAGS_COMPILE: unbound variable
```
