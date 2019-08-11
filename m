From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: make the nixpkgs symlink permanent
Date: Sun, 11 Aug 2019 15:03:44 +0000
Message-ID: <51026.c520235180@nixpkgs.nixlore.dev>
In-Reply-To: <51026@nixpkgs.nixlore.dev>
References: <51026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51026#issuecomment-520235180
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for records/reference -- I used following construction to reach similar behavior

```
{ config, lib, pkgs, ... }:

let localNixpkgs = import ../bootstrap/nixpkgs.nix; in

with lib;
{
    nix.nixPath = [
        "nixpkgs=/etc/nixpkgs"
    ];

    environment.etc = [ {
        source = localNixpkgs; target = "nixpkgs";
    }];
}
```

It used in conjuction with "pinned" nixpkgs revision, and provide default vetted nixpkgs for ordinary nix-shell users.
