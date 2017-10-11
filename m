From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] locatedb: fix startup fail due to systemd path capabilities
Date: Wed, 11 Oct 2017 13:02:30 +0000
Message-ID: <30312.rc144003177@nixpkgs.nixlore.dev>
In-Reply-To: <30312.rc143979407@nixpkgs.nixlore.dev>
References: <30312@nixpkgs.nixlore.dev> <30312.rc143979407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30312#discussion_r144003177
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/locate.nix b/nixos/modules/misc/locate.nix
> @@ -125,13 +125,23 @@ in {
> [...]
> +    # because ReadWritePaths fails when the directory doesn't already exist
> +    systemd.services.locatedb-setup =
> +      { description = "Create locatedb state on first run";
> +        script = ''
> +            mkdir -m 0755 -p ${dirOf cfg.output}
> +        '';
> +        requiredBy = [ "update-locatedb.service" ];
> +        before = [ "update-locatedb.service" ];

Oh I forgot. This was probably causing the first invocation problems.
