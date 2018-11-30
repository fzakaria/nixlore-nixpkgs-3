From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cockroachdb: create service
Date: Fri, 30 Nov 2018 18:24:12 +0000
Message-ID: <38665.rc237955974@nixpkgs.nixlore.dev>
In-Reply-To: <38665.patch.79fbbb3f7e7a@nixpkgs.nixlore.dev>
References: <38665@nixpkgs.nixlore.dev> <38665.patch.79fbbb3f7e7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38665#discussion_r237955974
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/cockroachdb.nix b/nixos/modules/services/databases/cockroachdb.nix
> @@ -0,0 +1,170 @@
> [...]
> +  ###### implementation
> +
> +  config = mkIf config.services.cockroachdb.enable {
> +
> +    users.extraUsers.cockroachdb = {
> +      description = "CockroachDB server user";
> +      group = "cockroachdb";
> +      uid = config.ids.uids.cockroachdb;

We probably want to give this user a shell as well so you can `sudo` to it easily.
