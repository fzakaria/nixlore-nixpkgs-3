From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-synapse: 1.9.1 -> 1.11.1
Date: Thu, 20 Feb 2020 13:38:19 +0000
Message-ID: <80447.rc382002347@nixpkgs.nixlore.dev>
In-Reply-To: <80447.rc381637434@nixpkgs.nixlore.dev>
References: <80447@nixpkgs.nixlore.dev> <80447.rc381637434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80447#discussion_r382002347
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -109,7 +109,34 @@ in
> [...]
> +          options = {
> +            name = mkOption {
> +              type = types.str;
> +              description = ''
> +                Name of the database to create.
> +              '';
> +            };
> +            lc_collate = mkOption {

So your main problem are those `ensure*` options, especially if there are additional options to configure a database or a user as those can be wrongly interpreted as declarative? And that the same issue exists with the GRANT-options for `ensureUsers`?

> If initialScript could work, I think that would be okay-ish

I'm not sure if I can agree here. I still remember the first time I used the postgresql-module a few years ago and it took me a while until I figured out that `initialScript` is only executed if `${cfg.dataDir}/.first_startup` doesn't exist. What I want to say is that this can be misinterpreted as well, but in the end the behavior of both `initialScript` and `ensure*` is currently well-documented and doesn't affect existing setups (at least in the case of matrix-synapse).

If you insist on not enhancing and using `ensure*` here, we can still revert #75294 and fix the issue in the systemd-unit.

Otherwise I personally think that this is a general issue with the way Nix "handles" state and further measures should be discussed in a separate issue.
