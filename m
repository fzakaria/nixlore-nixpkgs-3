From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission service: `mkdir -p` and `chmod` the download and incomplete dirs provided by users
Date: Sun, 08 Nov 2015 21:01:15 +0000
Message-ID: <10158.c154871566@nixpkgs.nixlore.dev>
In-Reply-To: <10158@nixpkgs.nixlore.dev>
References: <10158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10158#issuecomment-154871566
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested this with a config _not_ specifying download-dir (i.e. relying on the nixos module default). Then it blows up (just like I feared):

```
$ cd $NIXPKGS/nixos
$ nix-build -A config.systemd.units.\"transmission.service\".unit
error: attribute ‘download-dir’ missing, at /home/bfo/nixpkgs/nixos/modules/services/torrent/transmission.nix:86:73
(use ‘--show-trace’ to show detailed location information)
```

@unaizalakain: I think you need to use some form of `cfg.settings ? download-dir`.
