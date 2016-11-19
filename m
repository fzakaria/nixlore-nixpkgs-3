From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boinc service: init
Date: Sat, 19 Nov 2016 02:20:13 +0000
Message-ID: <20429.rc88769850@nixpkgs.nixlore.dev>
In-Reply-To: <20429.patch.db50ae78d0f2@nixpkgs.nixlore.dev>
References: <20429@nixpkgs.nixlore.dev> <20429.patch.db50ae78d0f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20429#discussion_r88769850
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/computing/boinc/client.nix b/nixos/modules/services/computing/boinc/client.nix
> @@ -0,0 +1,84 @@
> [...]
> +      };
> +
> +      systemd.services.boinc = {
> +        description = "BOINC Client";
> +        requires = ["network.target"];
> +        wantedBy = ["multi-user.target"];
> +        script = ''
> +          test -d ${cfg.dataDir} || mkdir -p ${cfg.dataDir}

`test -d || mkdir -p` is a little redundant, imo.

Also, relying on `user.home = dataDir` to create the state directory is a little fragile (also doesn't make too much sense to both rely on `user.home` and trying to create the dir manually). Initializing the directory as root in `preStart` is more robust.
