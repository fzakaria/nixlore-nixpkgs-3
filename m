From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-synapse: 1.9.1 -> 1.11.1
Date: Thu, 20 Feb 2020 02:02:30 +0000
Message-ID: <80447.rc381665961@nixpkgs.nixlore.dev>
In-Reply-To: <80447.rc381637434@nixpkgs.nixlore.dev>
References: <80447@nixpkgs.nixlore.dev> <80447.rc381637434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80447#discussion_r381665961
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

First of all, thanks a lot for raising your concerns about those patches!

> I think ensure is in general a "bad word" for a declarative tool like NixOS

Those options were introduced earlier (we have `ensure{Users,Databases}` for quite a while now). Also, I'd like to mention that previously options such as [`initialScript`](https://nixos.org/nixos/options.html#services.postgresql.initialscript) were used that were even more impure.

Or in other words: do you have a suggestion how to manage that kind of state in Nix? (Admittedly I'm fairly unsafe when it comes to state in Nix, I mostly use workarounds like those `ensure*`-options or `initialScript` as I'm currently not aware of a better solution).

> @aanderse and @flokli and I have talked in the past about supporting this in a way similar to the "users" support (mutableUsers / creation / deletion as needed.)

In case this was discussed in IRC - do you have a link to that discussion? :) 

> In particular, I'm uncomfortable with these lc_collate and lc_ctype options because they are not declarative, and don't ensure these databases are as specified. In other words, this is creating a type of untracked state where the configuration.nix is lying about the system, something I think we should try hard to avoid.

As already mentioned, I'm rather uncomfortable when it comes to actual state-management with Nix. May I ask if you have a different suggestion (don't get me wrong - I don't expect you to know "the perfect" solution just because you raised concerns about those patches. I'm just curious as I currently don't know any better fix than the one I filed here).
