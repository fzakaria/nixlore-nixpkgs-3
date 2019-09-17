From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/boot: Make sure interfaces are renamed in stage-1
Date: Tue, 17 Sep 2019 08:40:40 +0000
Message-ID: <68953.c532122616@nixpkgs.nixlore.dev>
In-Reply-To: <68953@nixpkgs.nixlore.dev>
References: <68953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68953#issuecomment-532122616
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also not sure if this is the right approach.  I'm still very confused how all this `udev` magic comes together. Because currently  if `networking.useNetworkd = false` then stage-2 doesn't have an `/etc/systemd/network/99-default.link` file , but from what I read from the manpages from systemd, we need this file present regardless if we're using `networkd` or not, as it is a file that is read by `udev`, not `networkd`.  (See  https://www.freedesktop.org/software/systemd/man/systemd.link.html for more info.

So I think we should also copy this file over to the `stage-2`  `/etc` directory otherwise no renaming happens in `stage-2` either. 

 But that begs the question, in the current scenario, why is `stage-2` `udev` trying to rename if there is no `99-default.link` to read the config from?

Edit:

I think `udev` will also look in `$out/systemd/network` for link files, at least in stage-2.    Though this is a hunch. I'm building a version of master with debug logging enabled for `udev` to investigate a bit more.
