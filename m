From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `cannot coerce a set to a string` error when users.ldap.daemon.enable is false
Date: Mon, 08 Aug 2016 16:55:53 +0000
Message-ID: <11361.c238299628@nixpkgs.nixlore.dev>
In-Reply-To: <11361@nixpkgs.nixlore.dev>
References: <11361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11361#issuecomment-238299628
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still works
```
$ cat ./ldap.nix 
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
/nix/store/q8lspf5643a561pc1dc3c2w9x5m9ci4l-nixos-vm
```
