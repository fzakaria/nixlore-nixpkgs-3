From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/digital-ocean-image: init
Date: Sun, 07 Jul 2019 22:14:26 +0000
Message-ID: <58464.rc300887859@nixpkgs.nixlore.dev>
In-Reply-To: <58464.rc300855565@nixpkgs.nixlore.dev>
References: <58464@nixpkgs.nixlore.dev> <58464.rc300855565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58464#discussion_r300887859
X-GitHub-Login: flokli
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

fair enough, the amazon cloud-init foo also only does it once.
