From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/digital-ocean-image: init
Date: Sun, 07 Jul 2019 18:38:06 +0000
Message-ID: <58464.rc300879576@nixpkgs.nixlore.dev>
In-Reply-To: <58464.rc300855565@nixpkgs.nixlore.dev>
References: <58464@nixpkgs.nixlore.dev> <58464.rc300855565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58464#discussion_r300879576
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/digital-ocean-config.nix b/nixos/modules/virtualisation/digital-ocean-config.nix
> @@ -0,0 +1,167 @@
> [...]
> +          chmod 600 /root/.ssh/authorized_keys
> +        '';
> +        serviceConfig = {
> +          Type = "oneshot";
> +          RemainAfterExit = true;
> +        };
> +        unitConfig = {
> +          ConditionFileExists = "!/root/.ssh/authorized_keys";

IIRC cloud-init is only really meant to be run once, I think you can override that behaviour if you really want to but many providers don't even allow you to modify the metadata. Does DO even have a way to update them?
