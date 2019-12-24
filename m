From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] knock: init at 0.7.8
Date: Tue, 24 Dec 2019 23:35:34 +0000
Message-ID: <74793.rc361232397@nixpkgs.nixlore.dev>
In-Reply-To: <74793.patch.51a483525028@nixpkgs.nixlore.dev>
References: <74793@nixpkgs.nixlore.dev> <74793.patch.51a483525028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74793#discussion_r361232397
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/knockd.nix b/nixos/modules/services/security/knockd.nix
> @@ -0,0 +1,142 @@
> [...]
> +
> +    extraPackages = mkOption {
> +      default = with pkgs; [ iptables iproute ];
> +      type = with types; listOf package;
> +      description = "Extra packages to add to PATH.";
> +    };
> +
> +    options = mkOption {

It's convention to not put such options into a separate attribute set. So I'd define `options.services.knockd.interface` instead
