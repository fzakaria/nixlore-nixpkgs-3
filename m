From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOps deploy build fails when using +1000 keys - bash argument list too long
Date: Fri, 21 Apr 2017 07:55:13 +0000
Message-ID: <25057.c296115135@nixpkgs.nixlore.dev>
In-Reply-To: <25057@nixpkgs.nixlore.dev>
References: <25057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25057#issuecomment-296115135
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is that our builder is bash and it the builder script is too long, you'll get this error.

Here is the derivation that fails to build: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/activation/top-level.nix#L106

Try adding somewhere below (inside the `mkDerivation` call):

```
passAsFile = [ "buildCommand" ];
```

This will pass the builder as a file, instead of a string. `pkgs.runCommand` uses the same workaround and it's the official Nix way to go around `argument list too long` limitation.
