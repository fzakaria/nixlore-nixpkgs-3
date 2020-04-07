From: "rudolph9" <rudolph9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox has broken U2F support
Date: Tue, 07 Apr 2020 21:09:39 +0000
Message-ID: <34747.c610622161@nixpkgs.nixlore.dev>
In-Reply-To: <34747@nixpkgs.nixlore.dev>
References: <34747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34747#issuecomment-610622161
X-GitHub-Login: rudolph9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those who stumbled on this trying to get a yubikey to work with firefox on nixOS adding:
```
hardware.u2f.enable = true;
```
to `/etc/nixos/configuration.nix` then running:
```
# nixos-rebuild switch
```
then logging out and logging in again should get it working.

I'm on 19.09.
