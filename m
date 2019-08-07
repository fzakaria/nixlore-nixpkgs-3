From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gitlab: Add support for secure secrets and more
Date: Wed, 07 Aug 2019 20:05:12 +0000
Message-ID: <66274.rc311739081@nixpkgs.nixlore.dev>
In-Reply-To: <66274.rc311656826@nixpkgs.nixlore.dev>
References: <66274@nixpkgs.nixlore.dev> <66274.rc311656826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66274#discussion_r311739081
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -402,43 +506,113 @@ in {
> [...]
> +          This should not be used in production, since it's stored in
> +          the world-readable nix store. Use
> +          <option>services.gitlab.secrets.secretFile</option>
> +          instead.
> +        '';
> +      };
> +
> +      secrets.secretFile = mkOption {

Hm, yeah, I guess they could be generated on first run. This would however be less declarative and hide state that is essential to read any backups made of the gitlab instance, so while it's initially more convenient, it might be worse in the long run...
