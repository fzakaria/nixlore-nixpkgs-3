From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tor: add hiddenServices.<name>.authorizeClient
Date: Wed, 07 Feb 2018 05:01:59 +0000
Message-ID: <34690.rc166519300@nixpkgs.nixlore.dev>
In-Reply-To: <34690.patch.355de06fe474@nixpkgs.nixlore.dev>
References: <34690@nixpkgs.nixlore.dev> <34690.patch.355de06fe474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34690#discussion_r166519300
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/tor.nix b/nixos/modules/services/security/tor.nix
> @@ -619,6 +622,34 @@ in
> [...]
> +               type = types.nullOr (types.submodule ({config, ...}: {
> +
> +                 options = {
> +
> +                   authType = mkOption {
> +                     type = types.enum [ "basic" "stealth" ];
> +                     description = ''
> +                       Eeither <literal>"basic"</literal> for a general-purpose authorization protocol

Typo: "Eeither"
