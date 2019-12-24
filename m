From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] knock: init at 0.7.8
Date: Tue, 24 Dec 2019 23:39:52 +0000
Message-ID: <74793.rc361232568@nixpkgs.nixlore.dev>
In-Reply-To: <74793.patch.51a483525028@nixpkgs.nixlore.dev>
References: <74793@nixpkgs.nixlore.dev> <74793.patch.51a483525028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74793#discussion_r361232568
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/knockd.nix b/nixos/modules/services/security/knockd.nix
> @@ -0,0 +1,142 @@
> [...]
> +  fullConfig = { inherit (cfg) options; } // cfg.knocks;
> +  knockdConf = pkgs.writeText "knockd.conf" (generators.toINI { } fullConfig);
> +in {
> +  options.services.knockd = {
> +    enable = mkEnableOption description;
> +
> +    extraPackages = mkOption {
> +      default = with pkgs; [ iptables iproute ];

Does the service work at all if these two packages aren't included here? If so, they should be set with `path = [ iptables iproute ] ++ extraPackages` instead, and this should default to `[]`
