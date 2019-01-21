From: "PsyanticY" <PsyanticY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-image: amazon-init script checks for nix expressions in userdata correctly
Date: Mon, 21 Jan 2019 15:34:26 +0000
Message-ID: <50763.rc249493670@nixpkgs.nixlore.dev>
In-Reply-To: <50763.rc249300652@nixpkgs.nixlore.dev>
References: <50763@nixpkgs.nixlore.dev> <50763.rc249300652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50763#discussion_r249493670
X-GitHub-Login: PsyanticY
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

@veprbl  thanks for the review. Would `Failed to evaluate user data with nix-instantiate; ignoring` be a more suitable message.
