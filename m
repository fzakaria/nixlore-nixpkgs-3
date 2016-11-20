From: "kierdavis" <kierdavis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boinc service: init
Date: Sun, 20 Nov 2016 02:53:36 +0000
Message-ID: <20429.rc88792513@nixpkgs.nixlore.dev>
In-Reply-To: <20429.rc88769806@nixpkgs.nixlore.dev>
References: <20429@nixpkgs.nixlore.dev> <20429.rc88769806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20429#discussion_r88792513
X-GitHub-Login: kierdavis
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

I'd already fixed this to use 'after' instead of 'requires' in my local installation of this package, but forgot to update it here. I've also added "local-fs.target", as the required data directory might not be on the root filesystem (as it is on my system).
