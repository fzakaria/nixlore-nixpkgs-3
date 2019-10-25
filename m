From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotifyd service doesn't work
Date: Fri, 25 Oct 2019 17:13:43 +0000
Message-ID: <71362.c546436706@nixpkgs.nixlore.dev>
In-Reply-To: <71362@nixpkgs.nixlore.dev>
References: <71362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71362#issuecomment-546436706
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This could be linked to the following line that appears when running `sudo nixos-rebuild switch`:
> 
> ```
> [/etc/tmpfiles.d/var.conf:19] Duplicate line for path "/var/cache", ignoring.
> ```
> 
> content of these files:
> 
> ```
> $ grep '/var/cache' /etc/tmpfiles.d/*
> /etc/tmpfiles.d/nixos.conf:d /var/cache 0755 root root -
> /etc/tmpfiles.d/systemd.conf:d /var/cache/private 0700 root root -
> /etc/tmpfiles.d/var.conf:d /var/cache 0755 - - -
> ```

This seems to be caused partly by `locate`. Though disabling locate doesn't resolve the `spotifyd` problem.

https://github.com/NixOS/nixpkgs/blob/a6b64a828d161cf8471e0bf5e709cef99b11f4e1/nixos/modules/misc/locate.nix#L129-L134
