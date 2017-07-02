From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Infinite recursion after updating to 17.03
Date: Sun, 02 Jul 2017 20:53:34 +0000
Message-ID: <24170.c312516350@nixpkgs.nixlore.dev>
In-Reply-To: <24170@nixpkgs.nixlore.dev>
References: <24170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24170#issuecomment-312516350
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eqyiel I think you copied the old one by mistakte? Now the workaround would be
```nix
{
  nixpkgs.config.platform = (import <nixpkgs/lib/systems/platforms.nix>).raspberrypi2;
} # N.B. wrote `examples.nix` before, which is different
```
But that shouldn't be necessary:
```nix
{ lib, ... }:

{
  nixpkgs.config.platform = lib.systems.examples.raspberrypi2;
}
```
should work.
