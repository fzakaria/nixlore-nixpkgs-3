From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Add nixpkgs.pkgs option
Date: Thu, 25 Jan 2018 23:33:57 +0000
Message-ID: <33700.c360636442@nixpkgs.nixlore.dev>
In-Reply-To: <33700@nixpkgs.nixlore.dev>
References: <33700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33700#issuecomment-360636442
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth 
> @nbp do we have a way to check if nixpkgs.config, nixpkgs.system or nixpkgs.overlays have been set by the user?

Yes you can do:
```
{ config, options, ...}:

let
  isSpecialized = options.nixpkgs.overlays.isDefined && options.nixpkgs.config.isDefined && options.nixpkgs.system.isDefined;
  isOverwritten = options.nixpkgs.pkgs.isDefined;
in
  …
```

While I understand what you are looking for, remember that this is a valid use-case to use `nixpkgs.pkgs` to ignore other options.  I guess what you might look for is if there is a priority inversion, where a forced overlays / config / system is not taken into account.  In such case we do not yet report the priority, but you might be able to extract it from the `opt.definitions`.
