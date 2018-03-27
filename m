From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zerotier module: add option to join network and open port
Date: Tue, 27 Mar 2018 23:40:16 +0000
Message-ID: <37949.rc177603894@nixpkgs.nixlore.dev>
In-Reply-To: <37949.patch.4c17ecae8d95@nixpkgs.nixlore.dev>
References: <37949@nixpkgs.nixlore.dev> <37949.patch.4c17ecae8d95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37949#discussion_r177603894
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/zerotierone.nix b/nixos/modules/services/networking/zerotierone.nix
> @@ -7,6 +7,16 @@ let
>  in
>  {
>    options.services.zerotierone.enable = mkEnableOption "ZeroTierOne";
> +
> +  options.services.zerotierone.joinNetwork = mkOption {
> +    default = null;

can you make this an array? It's possible to join multiple networks at the same time.
