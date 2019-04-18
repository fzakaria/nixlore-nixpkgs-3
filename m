From: "eamsden" <eamsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/digital-ocean-image: init
Date: Thu, 18 Apr 2019 11:49:50 +0000
Message-ID: <58464.rc276628719@nixpkgs.nixlore.dev>
In-Reply-To: <58464.rc276498653@nixpkgs.nixlore.dev>
References: <58464@nixpkgs.nixlore.dev> <58464.rc276498653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58464#discussion_r276628719
X-GitHub-Login: eamsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/digital-ocean-init.nix b/nixos/modules/virtualisation/digital-ocean-init.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +            if [[ -n "$channels" ]]; then
> +              printf "%s" "$channels" > /root/.nix-channels
> +              nix-channel --update
> +            fi
> +
> +            echo "setting configuration from Digital Ocean user data"
> +            cp "$userData" /etc/nixos/configuration.nix

I was thinking along those lines too. But maybe we should stick to what the AWS/GCE images do, which is to put the user data in `/etc/nixos/configuration.nix`, and then make an issue to discuss this. Or we could just lead the way in doing things in a bit nicer way.
