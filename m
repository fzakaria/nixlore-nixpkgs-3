From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sympa: init at 6.2.52 + NixOS module
Date: Mon, 29 Jul 2019 16:44:23 +0000
Message-ID: <65397.rc308328962@nixpkgs.nixlore.dev>
In-Reply-To: <65397.rc308010704@nixpkgs.nixlore.dev>
References: <65397@nixpkgs.nixlore.dev> <65397.rc308010704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65397#discussion_r308328962
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/sympa.nix b/nixos/modules/services/mail/sympa.nix
> @@ -0,0 +1,536 @@
> [...]
> +
> +      enable = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = "Whether to enable Sympa mailing list manager.";
> +      };
> +
> +      package = mkOption {

Ah, it's probably a leftover from when I was trying to figure out how to pass `dataDir` to the package, will remove it.
