From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `cannot coerce a set to a string` error when users.ldap.daemon.enable is false
Date: Tue, 09 Aug 2016 13:54:27 +0000
Message-ID: <11361.c238559976@nixpkgs.nixlore.dev>
In-Reply-To: <11361@nixpkgs.nixlore.dev>
References: <11361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11361#issuecomment-238559976
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should mention that I'm still on stable branch.
```
$ cat ldap.nix 
{ config, lib, ... }:

{
  users.ldap = {
    enable = true;
    server = "";
    base = "";
    daemon.enable = false;
    bind.distinguishedName = "foo@example.com";
  };
}
$ nix-build -I nixos-config=./ldap.nix '<nixpkgs/nixos>' -A vm
error: cannot coerce a set to a string, at /nix/store/dnfca8r2s9m2rf925p9r9z8rl3q35zl5-nixos-16.03.1171.9cb194c/nixos/nixpkgs/nixos/modules/config/ldap.nix:193:53
(use ‘--show-trace’ to show detailed location information)
```
Maybe it's fixed in unstable. I can't verify that, myself, though.
