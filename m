From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libusb1: enable compiling with musl
Date: Tue, 22 Oct 2019 10:00:13 +0000
Message-ID: <71563.c544889498@nixpkgs.nixlore.dev>
In-Reply-To: <71563@nixpkgs.nixlore.dev>
References: <71563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71563#issuecomment-544889498
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was a good suggestion by @nh2 to add a top-level `enableSystemd` argument: https://github.com/NixOS/nixpkgs/pull/71575#issuecomment-544782754

I have done this in f4fc02e.

You can see how this `enableSystemd` argument works:

```console
$ nix-build -A libusb1
...
/nix/store/4v7wlxmhch7q9nvv125bzcdfzki5vzdv-libusb-1.0.23
$ nix show-derivation ./result | grep -i systemd
      "/nix/store/q42ibginb26cr9xs1vly9b5gxjjzzw3i-systemd-243.drv": [
...
$ nix-build -E 'with import ./. {}; libusb1.override { enableSystemd = false; }'
...
/nix/store/8awlhj1cmphpaycgvs742r4p7vya1gz5-libusb-1.0.23
$ nix show-derivation ./result | grep -i systemd # no deps on systemd...
$ nix-build -A pkgsMusl.libusb1
...
/nix/store/qqq6bgrsxd28wqy4cd6npwcv4hz1d3qv-libusb-1.0.23
$ nix show-derivation ./result | grep -i systemd # no deps on systemd
$
```
