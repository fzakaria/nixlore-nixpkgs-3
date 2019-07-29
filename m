From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mpd: nixos module support for standard users
Date: Mon, 29 Jul 2019 10:23:04 +0000
Message-ID: <62771.rc308157526@nixpkgs.nixlore.dev>
In-Reply-To: <62771.patch.ec0d7628d01e@nixpkgs.nixlore.dev>
References: <62771@nixpkgs.nixlore.dev> <62771.patch.ec0d7628d01e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62771#discussion_r308157526
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
> @@ -136,67 +144,73 @@ in {
>            parameter is omitted from the configuration.
>          '';
>        };
> +
> +      addBinariesToGlobalEnvironment = mkOption {

Personally I'm not a fan of options that simply add binaries to the global environment mostly because it is very simple to have the user do so themselves. I'm not sure if my opinion on this is popular or not. :man_shrugging:
