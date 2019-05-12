From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/digital-ocean-image: init
Date: Sun, 12 May 2019 14:10:22 +0000
Message-ID: <58464.rc283138612@nixpkgs.nixlore.dev>
In-Reply-To: <58464.rc276498653@nixpkgs.nixlore.dev>
References: <58464@nixpkgs.nixlore.dev> <58464.rc276498653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58464#discussion_r283138612
X-GitHub-Login: infinisil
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

What @arianvp suggested sounds much better, I don't think there's much to discuss there. I'd just go ahead and do it this way, which can serve as an example for others.
