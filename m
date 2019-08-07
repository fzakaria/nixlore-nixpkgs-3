From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gitlab: Add support for secure secrets and more
Date: Wed, 07 Aug 2019 21:21:00 +0000
Message-ID: <66274.rc311768531@nixpkgs.nixlore.dev>
In-Reply-To: <66274.rc311656826@nixpkgs.nixlore.dev>
References: <66274@nixpkgs.nixlore.dev> <66274.rc311656826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66274#discussion_r311768531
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

I'll clarify I mean `services.gitea.database.createLocally` which is very separate than if you had a `services.gitea.createLocally` (I'm not sure what that might imply). A `database.createLocally` only implies that a local database and database user should be provisioned.

I'm not overly familiar with the `gitlab` module so if I'm wrong about automatically creating secrets please say so. Maybe the automated backups imply automatically generating secrets is a bad idea... though we didn't think that was the case with `gitea`.
