From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netatalk: 3.1.0 -> 3.1.7 with ehmry's service module and bug fixes
Date: Tue, 29 Sep 2015 09:27:21 +0000
Message-ID: <9245.c144004935@nixpkgs.nixlore.dev>
In-Reply-To: <9245@nixpkgs.nixlore.dev>
References: <9245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9245#issuecomment-144004935
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you get a chance, it would be nice if the volumes were an attribute set, rather than a list. This is because samba and rsyncd use that format, so you can do things like:

``` nix
let
  shares =
    { foo = { path = "/srv/foo"; };
      bar = { path = "/srv/bar"; };
    };
in
{
  services.rsyncd.modules   = shares;
  services.samba.shares     = shares;
  services.netatalk.volumes = shares;
}
```

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/network-filesystems/rsyncd.nix#L71

I'd do that and try and fix it myself but my NixOS machine is being occupied for more esoteric purposes.
