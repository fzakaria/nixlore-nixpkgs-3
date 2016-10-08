From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogs: init module
Date: Sat, 08 Oct 2016 16:54:33 +0000
Message-ID: <19363.rc82505878@nixpkgs.nixlore.dev>
In-Reply-To: <19363.patch.67c451206005@nixpkgs.nixlore.dev>
References: <19363@nixpkgs.nixlore.dev> <19363.patch.67c451206005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19363#discussion_r82505878
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gogs.nix b/nixos/modules/services/misc/gogs.nix
> @@ -0,0 +1,195 @@
> [...]
> +        description = "Group account under which Gogs runs.";
> +      };
> +
> +      database = {
> +        type = mkOption {
> +          type = types.str;
> +          default = "sqlite3";
> +          description = "Database engine to use. Either `mysql`, `postgres`or `sqlite3`.";

If there is only a limited number of possible values you can use `types.enum` like for example [here](https://github.com/NixOS/nixpkgs/blob/56904d7c423f2b13b37fbd29f39bbb4b52bc7824/nixos/modules/virtualisation/docker.nix#L43).
