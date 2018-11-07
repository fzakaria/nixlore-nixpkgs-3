From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] trivial: tiny cleanups and fixes
Date: Wed, 07 Nov 2018 14:42:15 +0000
Message-ID: <49864.rc231531643@nixpkgs.nixlore.dev>
In-Reply-To: <49864.patch.2403464720f6@nixpkgs.nixlore.dev>
References: <49864@nixpkgs.nixlore.dev> <49864.patch.2403464720f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49864#discussion_r231531643
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release.nix b/nixos/release.nix
> @@ -108,7 +108,7 @@ let
>      let
>        configEvaled = import lib/eval-config.nix {
>          inherit system;
> -        modules = [ module versionModule ];
> +        modules = [ configuration module versionModule ];

Looks like `[ configuration module versionModule ]` should be factored out across the entire file.
