From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bees: init at 0.6.1; nixos/modules: services.bees init
Date: Mon, 19 Nov 2018 23:55:39 +0000
Message-ID: <48423.rc234826006@nixpkgs.nixlore.dev>
In-Reply-To: <48423.patch.86db2f394cdc@nixpkgs.nixlore.dev>
References: <48423@nixpkgs.nixlore.dev> <48423.patch.86db2f394cdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48423#discussion_r234826006
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/bees.nix b/nixos/modules/services/misc/bees.nix
> @@ -0,0 +1,93 @@
> [...]
> +
> +  cfg = config.services.beesd;
> +
> +  fsOptions = with types; {
> +    options.spec = mkOption {
> +      type = str;
> +      description = ''
> +        Specification usable by findmnt; ie. LABEL=foo, UUID=bar, etc.

Can you add maybe some more description and an example to this option? It's kind of unclear to me what's it for. (Example by setting `example = "<example value>";`)
