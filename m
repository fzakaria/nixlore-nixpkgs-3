From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP lib.duration: add basic duration functions
Date: Mon, 06 Aug 2018 21:01:28 +0000
Message-ID: <43852.c410851839@nixpkgs.nixlore.dev>
In-Reply-To: <43852@nixpkgs.nixlore.dev>
References: <43852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43852#issuecomment-410851839
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm I think many NixOS options that contains the string "second" or "minute" are candidates for using this type (well the one with int fallback for backwards compatibility). Taking two random examples from the manual:

[`boot.initrd.luks.devices.<name?>.yubikey.gracePeriod`](https://nixos.org/nixos/manual/options.html#opt-boot.initrd.luks.devices._name__.yubikey.gracePeriod) could be
```
boot.initrd.luks.devices.<name?>.yubikey.gracePeriod

    Duration of time to wait before attempting to find the Yubikey.

    Type: duration

    Default: 2 seconds
```
and

[`services.factorio.autosave-interval`](https://nixos.org/nixos/manual/options.html#opt-services.factorio.autosave-interval) could be
```
services.factorio.autosave-interval

    Autosave interval.

    Type: null or duration

    Default: null

    Example: 10 minutes
```
