From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] 3proxy: init at 0.8.13
Date: Sat, 12 Oct 2019 12:18:44 +0000
Message-ID: <67507.rc334235211@nixpkgs.nixlore.dev>
In-Reply-To: <67507.rc334229626@nixpkgs.nixlore.dev>
References: <67507@nixpkgs.nixlore.dev> <67507.rc334229626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67507#discussion_r334235211
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/3proxy.nix b/nixos/modules/services/networking/3proxy.nix
> @@ -0,0 +1,460 @@
> [...]
> +      description = ''
> +        Extra configuration, appended to the 3proxy configuration file.
> +      '';
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services."3proxy" = {

Added ```DynamicUser = true```. I don't think there is a need for an extra capabilities.
