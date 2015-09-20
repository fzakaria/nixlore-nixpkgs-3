From: "aaronlevin" <aaronlevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broadcom drivers don't compile with linuxPackages_4_2
Date: Sun, 20 Sep 2015 19:40:30 +0000
Message-ID: <9948.c141825276@nixpkgs.nixlore.dev>
In-Reply-To: <9948@nixpkgs.nixlore.dev>
References: <9948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9948#issuecomment-141825276
X-GitHub-Login: aaronlevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cstrahan: I disabled the `broadcom-sta` package in `hardware-configuration.nix` and it still didn't work. Looking at `journalctl` logs I see this:

```
Sep 20 21:37:40 aaronlevin-nixos systemd-modules-load[463]: Failed to find module 'wl'
```
