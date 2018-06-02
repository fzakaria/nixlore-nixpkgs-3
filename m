From: "phryneas" <phryneas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/programs.mosh: refactor
Date: Sat, 02 Jun 2018 20:23:47 +0000
Message-ID: <41375.rc192569528@nixpkgs.nixlore.dev>
In-Reply-To: <41375.rc192566697@nixpkgs.nixlore.dev>
References: <41375@nixpkgs.nixlore.dev> <41375.rc192566697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41375#discussion_r192569528
X-GitHub-Login: phryneas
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

Actually, it's just a setguid-wrapper, also one for a group that doesn't really have many implications. I'll definitely have to change that comment from `suid` to `guid`.
With that knowledge, would you still prefer the `false` default?

The functionality of mosh logging to /var/run/utmp is something that I believe should be activated by default, as it is pretty much expected behaviour that you can see pending logged in users. (ssh doesn't have that problem since it's running a root daemon)
