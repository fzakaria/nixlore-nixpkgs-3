From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Mount a separate filesystem for /run/setuid-wrapper-dirs
Date: Wed, 21 Sep 2016 01:04:04 +0000
Message-ID: <18689.c248481503@nixpkgs.nixlore.dev>
In-Reply-To: <18689@nixpkgs.nixlore.dev>
References: <18689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18689#issuecomment-248481503
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tests.misc.x86_64-linux` suceeds for me, but with `tests.installer.simple.x86_64-linux` I get:

```
machine# error: anonymous function at /nix/store/mfha4lkndz2s3s6ighgq13xqnxcmmhy6-nixos-16.09.git.8419662/nixos/pkgs/development/libraries/libvorbis/default.nix:1:1 called without required argument ‘gconf’, at /nix/store/mfha4lkndz2s3s6ighgq13xqnxcmmhy6-nixos-16.09.git.8419662/nixos/lib/customisation.nix:56:12
machine# (use ‘--show-trace’ to show detailed location information)
```

no idea where this comes from (I don't even have `gconf` in arguments for this derivation).
