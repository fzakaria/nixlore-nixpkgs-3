From: "correabuscar" <correabuscar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mlocate incorrectly warns about lack of user support
Date: Wed, 28 Feb 2024 11:10:46 +0000
Message-ID: <30864.c1968755057@nixpkgs.nixlore.dev>
In-Reply-To: <30864@nixpkgs.nixlore.dev>
References: <30864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30864#issuecomment-1968755057
X-GitHub-Login: correabuscar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To avoid ```updatedb: can not find group `mlocate'```, this is needed:
```
services.locate.package = pkgs.mlocate;
```
it's needed because it creates the `mlocate` group.

That error happens when using:
```
environment.systemPackages = with pkgs; [
...
  mlocate
];
```
with or without:
```
services.locate.enable = true;
```
and then doing something like `sudo updatedb`.

But if not using the `environment.systemPackages = with pkgs; [ mlocate ];` (so only using the `services.locate.enable = true;` alone) then there's no ```updatedb: can not find group `mlocate'``` error, because the service itself uses a different package's `updatedb` by default, it's from `findutils` package.

The source: https://github.com/NixOS/nixpkgs/blob/nixos-23.11/nixos/modules/misc/locate.nix

**EDIT:** 
I made some mistakes initially, you can see post history for that.
