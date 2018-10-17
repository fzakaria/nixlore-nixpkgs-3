From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gsignond: init at 1.0.7
Date: Wed, 17 Oct 2018 23:46:37 +0000
Message-ID: <43133.rc226129855@nixpkgs.nixlore.dev>
In-Reply-To: <43133.patch.4f4e20bc7934@nixpkgs.nixlore.dev>
References: <43133@nixpkgs.nixlore.dev> <43133.patch.4f4e20bc7934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43133#discussion_r226129855
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gsignond.nix b/nixos/modules/services/desktops/gsignond.nix
> @@ -0,0 +1,43 @@
> [...]
> +        default = false;
> +        description = ''
> +          Whether to enable gSignOn daemon, a DBus service
> +          which performs user authentication on behalf of its clients.
> +        '';
> +      };
> +
> +      withPlugins = mkOption {

I think the option should be named just `plugins`. No other module uses `withPlugins`.
