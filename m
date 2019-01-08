From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/earlyoom: add notificationsCommand option
Date: Tue, 08 Jan 2019 15:05:12 +0000
Message-ID: <53444.rc246028668@nixpkgs.nixlore.dev>
In-Reply-To: <53444.rc245870096@nixpkgs.nixlore.dev>
References: <53444@nixpkgs.nixlore.dev> <53444.rc245870096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53444#discussion_r246028668
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/earlyoom.nix b/nixos/modules/services/system/earlyoom.nix
> @@ -63,6 +63,15 @@ in
>            Enable debugging messages.
>          '';
>        };
> +
> +      notificationsCommand = mkOption {
> +        type = types.string;

Yeah, `types.string` concatenates strings for merging, which is almost never what you want, so that's why it's deprecated.
