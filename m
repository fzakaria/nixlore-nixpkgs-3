From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boinc service: init
Date: Sat, 19 Nov 2016 02:18:08 +0000
Message-ID: <20429.rc88769806@nixpkgs.nixlore.dev>
In-Reply-To: <20429.patch.db50ae78d0f2@nixpkgs.nixlore.dev>
References: <20429@nixpkgs.nixlore.dev> <20429.patch.db50ae78d0f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20429#discussion_r88769806
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/computing/boinc/client.nix b/nixos/modules/services/computing/boinc/client.nix
> @@ -0,0 +1,84 @@
> [...]
> +        description = "BOINC Client";
> +        home = cfg.dataDir;
> +        isSystemUser = true;
> +      };
> +
> +      systemd.services.boinc = {
> +        description = "BOINC Client";
> +        requires = ["network.target"];

Most of the time, `after = [ "network.target" ]` is more appropriate than directly pulling in network (it is part of the normal boot process; also, dependency without ordering implies parallel activation, so if the service truly _needs_ network to start, this is underspecified).
