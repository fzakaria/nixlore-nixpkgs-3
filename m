From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-image: amazon-init script checks for nix expressions in userdata correctly
Date: Mon, 21 Jan 2019 18:57:27 +0000
Message-ID: <50763.rc249552808@nixpkgs.nixlore.dev>
In-Reply-To: <50763.rc249300652@nixpkgs.nixlore.dev>
References: <50763@nixpkgs.nixlore.dev> <50763.rc249300652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50763#discussion_r249552808
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/amazon-init.nix b/nixos/modules/virtualisation/amazon-init.nix
> @@ -26,12 +26,14 @@ let
> [...]
> -        echo "user data does not appear to be a Nix expression; ignoring"
> -        exit
> +        nix-instantiate --eval-only "$userData" &> /dev/null
> +        if [ $? -eq 0 ]; then
> +          echo "setting configuration from EC2 user data"
> +          cp "$userData" /etc/nixos/configuration.nix
> +        else
> +          echo "user data does not appear to be a Nix expression; ignoring"

Ok, maybe, evaluate wasn't a right word here. How about "user data is not a valid Nix expression; ignoring"?
