From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pppd: init
Date: Mon, 14 Oct 2019 09:13:48 +0000
Message-ID: <71105.rc334388075@nixpkgs.nixlore.dev>
In-Reply-To: <71105.rc334379236@nixpkgs.nixlore.dev>
References: <71105@nixpkgs.nixlore.dev> <71105.rc334379236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71105#discussion_r334388075
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pppd.nix b/nixos/modules/services/networking/pppd.nix
> @@ -0,0 +1,137 @@
> [...]
> +            options = {
> +              name = mkOption {
> +                example = "dialup";
> +                type = types.str;
> +                description = "Name of the PPP peer.";
> +              };
> +
> +              enable = mkOption {

Yes, in this case I think the default should be true because it only matters if the submodule exists. So the most likely use case for this option is "I want to temporarily disable this 1 peer".
