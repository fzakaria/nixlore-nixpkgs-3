From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] make nixos.stateVersion mandatory
Date: Wed, 07 Aug 2019 16:13:09 +0000
Message-ID: <65314.c519166173@nixpkgs.nixlore.dev>
In-Reply-To: <65314@nixpkgs.nixlore.dev>
References: <65314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65314#issuecomment-519166173
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm contra to adding _mandatory_ options. I'm also against of having `assert`s about `filesystems."/"` and `boot.loader`. We should remove those out for 
```
$ nix build -f ./nixos system --arg configuration '{ services.postgresql.enable = true; }' 
```
to just build.

It should be `nixos-install` or `nixos-rebuild` who should check whether `stateVersion` is configured correctly.
