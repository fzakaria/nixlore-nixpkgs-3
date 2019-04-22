From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Jellyfin module
Date: Mon, 22 Apr 2019 13:21:29 +0000
Message-ID: <59465.rc277288411@nixpkgs.nixlore.dev>
In-Reply-To: <59465.rc276324807@nixpkgs.nixlore.dev>
References: <59465@nixpkgs.nixlore.dev> <59465.rc276324807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59465#discussion_r277288411
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellyfin.nix b/nixos/modules/services/misc/jellyfin.nix
> @@ -0,0 +1,59 @@
> [...]
> +        Restart = "on-failure";
> +      };
> +    };
> +
> +    users.users = mkIf (cfg.user == "jellyfin") {
> +      jellyfin = {
> +        group = cfg.group;
> +        uid = config.ids.uids.jellyfin;

Correct me if I'm wrong, but from the perl script you have linked @aanderse NixOS will keep compare UIDs and GIDs after and before a rebuild and force them to be the same if they change, right? But it prints a warning message which makes me think that we should probably avoid triggering it, but I don't know enough about the code convention of nixpkgs in this particular instance ^^
