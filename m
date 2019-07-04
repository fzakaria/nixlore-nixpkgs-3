From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] system.autoUpgrade: optionally allow rebooting the system on kernel change
Date: Thu, 04 Jul 2019 07:52:12 +0000
Message-ID: <64267.rc300271397@nixpkgs.nixlore.dev>
In-Reply-To: <64267.patch.4b5c00fff931@nixpkgs.nixlore.dev>
References: <64267@nixpkgs.nixlore.dev> <64267.patch.4b5c00fff931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64267#discussion_r300271397
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -53,6 +53,16 @@ let cfg = config.system.autoUpgrade; in
> [...]
>        };
>  
> +      allowReboot = mkOption {
> +        default = false;
> +        type = types.bool;
> +        description = ''
> +          Shall the system be rebooted if the new configuration
> +          uses a different kernel, kernel modules or initrd

please rephrase so it is not a question (documentation style uniformity)
