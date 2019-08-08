From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gitlab: Add support for secure secrets and more
Date: Thu, 08 Aug 2019 07:13:35 +0000
Message-ID: <66274.rc311885577@nixpkgs.nixlore.dev>
In-Reply-To: <66274.rc311656826@nixpkgs.nixlore.dev>
References: <66274@nixpkgs.nixlore.dev> <66274.rc311656826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66274#discussion_r311885577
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

Yes, I got that, but at least two of the secrets are used to encrypt contents of the database. In a comment in another thread you said:

>Some people may wish to provision their own database, or be migrating from an existing install so `createLocally` is nice to have.

Which wouldn't be possible unless the secrets are also configurable.

Although I would agree that it's nice to just have to set `services.gitlab.enable = true` to get gitlab up and running, I feel like it would come at too high a cost in this case:

- Not offering the secrets as options makes migration and manual provision tricky and is potentially hostile to beginners who don't know of their importance
- Generating only unset secrets opens up a new can of worms of user errors (not that this was suggested, but I thought of it as an alternative)

What I can think of as a reasonable middle ground would be to introduce a new option `generateSecrets`, which would control this behavior, and have it turned off by default. Maybe this should also be done for gitea, erring on the side of control over magic, but I don't know enough about gitea to say. :)
