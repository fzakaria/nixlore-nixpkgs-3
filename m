From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/mysql: split database provisioning into a separate systemd unit
Date: Sun, 09 Aug 2020 18:53:39 +0000
Message-ID: <81432.rc467616374@nixpkgs.nixlore.dev>
In-Reply-To: <81432.rc467545663@nixpkgs.nixlore.dev>
References: <81432@nixpkgs.nixlore.dev> <81432.rc467545663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81432#discussion_r467616374
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -438,72 +510,64 @@ in
> [...]
> +
> +      serviceConfig = mkMerge [
> +        commonServiceConfig
> +        {
> +          Type = "oneshot";
> +          RemainAfterExit = true;
> +        }
> +      ];

@Izorkin currently `mysql57` and `mysql80` only provide `root` as an administrative user. I have a few ideas to "fix" this, though. I'll address that in a future PR because currently the module runs the `ExecStartPost` script as `root` anyways, so this PR isn't adding any additional `root` privileges.
