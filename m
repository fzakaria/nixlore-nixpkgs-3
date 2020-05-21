From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doas: let wheel keepEnv by default
Date: Thu, 21 May 2020 21:42:48 +0000
Message-ID: <88546.c632361782@nixpkgs.nixlore.dev>
In-Reply-To: <88546@nixpkgs.nixlore.dev>
References: <88546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88546#issuecomment-632361782
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this propagates the env by default, which is consistent with `sudo`'s default behavior on NixOS. This can be overridden by supplying any rule that either doesn't specify `keepEnv`, or explicitly sets it to false (the default).

Without `keepenv` for `doas`, and with `SETENV: ALL` for `sudo`:
```
[vin@scadrial:~]$ doas nixos-rebuild dry-build
building the system configuration...
error: file 'nixpkgs/nixos' was not found in the Nix search path (add it using $NIX_PATH or -I)
# failure :(

[vin@scadrial:~]$ sudo nixos-rebuild dry-build
building the system configuration...
# success!
```

With `keepenv` for `doas`:
```
[vin@scadrial:~]$ doas nixos-rebuild dry-build
building the system configuration...
# success!
```
