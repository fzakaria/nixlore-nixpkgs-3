From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mptcp: multipath TCP module
Date: Wed, 04 Sep 2019 09:09:10 +0000
Message-ID: <68092.rc320652699@nixpkgs.nixlore.dev>
In-Reply-To: <68092.patch.aa4c1298c690@nixpkgs.nixlore.dev>
References: <68092@nixpkgs.nixlore.dev> <68092.patch.aa4c1298c690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68092#discussion_r320652699
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mptcp/default.nix b/nixos/modules/services/networking/mptcp/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +    enable = mkEnableOption "Multipath TCP (MPTCP)";
> +
> +    debug = mkEnableOption "Debug support";
> +
> +    package = mkOption {
> +      type = types.package;
> +      default = pkgs.linux_mptcp;

`defaultText` is needed as well
