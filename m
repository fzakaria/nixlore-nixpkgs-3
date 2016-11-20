From: "kierdavis" <kierdavis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boinc service: init
Date: Sun, 20 Nov 2016 02:59:58 +0000
Message-ID: <20429.rc88792554@nixpkgs.nixlore.dev>
In-Reply-To: <20429.rc88769850@nixpkgs.nixlore.dev>
References: <20429@nixpkgs.nixlore.dev> <20429.rc88769850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20429#discussion_r88792554
X-GitHub-Login: kierdavis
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

The 'test' is indeed redundant; accidentally left it in after debugging why the service was complaining about a non-existent data directory during startup (turns out ZFS filesystems aren't included in `local-fs.target`, and so aren't mounted by the time this service starts, but that's another issue).

The user has `createHome = false`, so it wouldn't be automatically trying to create the home directory. There's no reason why the home directory needs to be set to the data directory, it just seemed like a sensible default.

Either way, I've moved the directory creation into a `preStart` hook.
