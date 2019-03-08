From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` with Gentoo-like use-flags
Date: Fri, 08 Mar 2019 01:26:53 +0000
Message-ID: <56227.c470768121@nixpkgs.nixlore.dev>
In-Reply-To: <56227@nixpkgs.nixlore.dev>
References: <56227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227#issuecomment-470768121
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `extraScope` should be function type, similar to `packageOverrides`.
> The example below doesn't work...

What example? I fear by making it into a function we might end up with `extraScopeOverlays` or something.

> huh, just discovered https://github.com/NixOS/nixpkgs/commit/7e48ecc0c00086455268960b6bc444efb4320821

<sarcasm>It looks to me like `haskellPackageOverrides` is missing there :]</sarcasm>

Btw, on that point, it is still not exactly clear to me what to do with `nixos/modules/misc/nixpkgs.nix`, evaluating `pkgs/top-level/config.nix` introduced here twice is not nice, IMHO. Doing `nixpkgs.config` merging only in NixOS is not nice either. The only way I have ATM consists of collecting assignments to `nixpkgs.config` without merging them in NixOS and supplying that list to `pkgs` for merging here. Thoughts?

> ... which leads us to #44601 and added controversies

It also reminds me that my comments with long technical arguments addressed to nixpkgs core members tend to be ignored. ¯\_(ツ)_/¯
