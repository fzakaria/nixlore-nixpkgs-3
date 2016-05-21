From: "philandstuff" <philandstuff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing network-manager.service systemd unit
Date: Sat, 21 May 2016 08:12:39 +0000
Message-ID: <15552.c220765349@nixpkgs.nixlore.dev>
In-Reply-To: <15552@nixpkgs.nixlore.dev>
References: <15552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15552#issuecomment-220765349
X-GitHub-Login: philandstuff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg nice guess!

The following line in my `/etc/nixos/configuration.nix` works around the problem for the moment:

```
  systemd.packages = [ pkgs.networkmanager.out ];
```

I'm now successfully running 16.09pre83796.d541e0d.

EDIT: I had previously tried `systemd.packages = [ pkgs.networkmanager ];` but that wasn't sufficient. I clearly don't understand multiple outputs as well as I thought.
