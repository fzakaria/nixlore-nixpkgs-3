From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pppd: init
Date: Tue, 15 Oct 2019 04:49:11 +0000
Message-ID: <71105.rc334751271@nixpkgs.nixlore.dev>
In-Reply-To: <71105.rc334380140@nixpkgs.nixlore.dev>
References: <71105@nixpkgs.nixlore.dev> <71105.rc334380140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71105#discussion_r334751271
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pppd.nix b/nixos/modules/services/networking/pppd.nix
> @@ -0,0 +1,137 @@
> [...]
> +              autostart = mkOption {
> +                type = types.bool;
> +                default = true;
> +                example = false;
> +                description = "Whether the PPP session is automatically started at boot time.";
> +              };
> +
> +              config = mkOption {

After reviewing the RFC, I believe there is no obvious mapping between pppd configs and nix. The format is just too weird and irregular.

However, per the RFC's recommendations for "unsuitable formats", I changed the type of `config` to `types.lines`, so at least specifying additional configuration works reasonably.
