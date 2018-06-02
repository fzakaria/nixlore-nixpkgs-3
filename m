From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/programs.mosh: refactor
Date: Sat, 02 Jun 2018 18:26:55 +0000
Message-ID: <41375.rc192566697@nixpkgs.nixlore.dev>
In-Reply-To: <41375.patch.7c34c28cfaac@nixpkgs.nixlore.dev>
References: <41375@nixpkgs.nixlore.dev> <41375.patch.7c34c28cfaac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41375#discussion_r192566697
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/mosh.nix b/nixos/modules/programs/mosh.nix
> @@ -16,10 +16,28 @@ in
> [...]
>      };
> +    withUtempter = mkOption {
> +      description = ''
> +        Whether to enable libutempter for mosh.
> +        This is required so that mosh can write to /var/run/utmp (which can be queried with `who` to display currently connected user sessions).
> +        Note, this will add a suid wrapper!
> +      '';
> +      default = true;

I'd prefer the default to be `false` since this option adds a setuid wrapper.
