From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] matrix-synapse: create and connect to local postgresql db
Date: Sat, 04 Nov 2017 02:51:45 +0000
Message-ID: <31223.rc148921173@nixpkgs.nixlore.dev>
In-Reply-To: <31223.rc148920625@nixpkgs.nixlore.dev>
References: <31223@nixpkgs.nixlore.dev> <31223.rc148920625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31223#discussion_r148921173
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-synapse.nix b/nixos/modules/services/misc/matrix-synapse.nix
> @@ -591,36 +629,57 @@ in {
> [...]
> -        home = "/var/lib/matrix-synapse";
> +      { name = user;
> +        group = group;
> +        home = "${cfg.state_path}";
>          createHome = true;
>          shell = "${pkgs.bash}/bin/bash";
> -        uid = config.ids.uids.matrix-synapse;
> +        uid = config.ids.uids."${user}";

Yeah, I suppose it is.  I didn't actually expose the user name, I was just trying to avoid duplication.  i'll put it back the way it was.
