From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway: Optimal NixOS integration
Date: Wed, 22 Jan 2020 05:25:33 +0000
Message-ID: <57602.c577013738@nixpkgs.nixlore.dev>
In-Reply-To: <57602@nixpkgs.nixlore.dev>
References: <57602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57602#issuecomment-577013738
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding systemd user service integration: I started to document my setup in https://nixos.wiki/wiki/Sway. Atm I have no time to integrate these changes into NixOS, but maybe somebody else has?

I tried your config, but had to make some changes (due to redshift):
Remove
```
    package = pkgs.redshift-wlr;
```

Add (top level)
```
location = {
 latitude = 40.7;
 longitude = -74.0;
}
```

Also, not relevant to redshift, but
```
    environment.PATH = lib.mkForce null;
```
had to be changed to
```
    environment.PATH = pkgs.lib.mkForce null;
```
because `lib` does not exist (not sure if I did this one right).
