From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gitlab: Add support for secure secrets and more
Date: Thu, 08 Aug 2019 10:32:27 +0000
Message-ID: <66274.rc311965997@nixpkgs.nixlore.dev>
In-Reply-To: <66274.rc311656826@nixpkgs.nixlore.dev>
References: <66274@nixpkgs.nixlore.dev> <66274.rc311656826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66274#discussion_r311965997
X-GitHub-Login: aanderse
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

> it's nice to just have to set `services.gitlab.enable = true` to get gitlab up and running

That should generally be one of the top goals of all module authors. The beauty of NixOS lies right there :smile:

That being said... you raise some really good points. I'm still inclined to think that restoring backups might involve some work from the sysadmin (and every sysadmin is already taking backups of state regularly I sure hope) so I'm less concerned about the drawbacks than you are. As far as secrets options go I've said my piece and will defer to your judgement on the matter. Thanks for hearing me out :smile:
