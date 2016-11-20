From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riak-cs: add to nixpkgs
Date: Sun, 20 Nov 2016 22:52:44 +0000
Message-ID: <20129.rc88814145@nixpkgs.nixlore.dev>
In-Reply-To: <20129.patch.bfc1ba475ab4@nixpkgs.nixlore.dev>
References: <20129@nixpkgs.nixlore.dev> <20129.patch.bfc1ba475ab4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20129#discussion_r88814145
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/riak-cs.nix b/nixos/modules/services/databases/riak-cs.nix
> @@ -0,0 +1,201 @@
> [...]
> +
> +    services.riak-cs = {
> +
> +      enable = mkEnableOption "riak-cs";
> +
> +      package = mkOption {
> +        type = types.package;
> +        default = "pkgs.riak-cs";

you need the actual package here, not a string.
