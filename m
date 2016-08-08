From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `cannot coerce a set to a string` error when users.ldap.daemon.enable is false
Date: Mon, 08 Aug 2016 16:23:03 +0000
Message-ID: <11361.c238290155@nixpkgs.nixlore.dev>
In-Reply-To: <11361@nixpkgs.nixlore.dev>
References: <11361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11361#issuecomment-238290155
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@a1russell,

I can't repro on 20f009d
```
$ cat ldap.nix 
{ config, lib, ... }:

{ users.ldap.daemon.enable = true; }

$ nix-build -I nixos-config=./ldap.nix '<nixpkgs/nixos>' -A vm
/nix/store/g9nlm0mmzmbwl2i6yw3sjs7nhih7xk3v-nixos-vm
```
Could you try to produce a minimal config file that repro's the error?
