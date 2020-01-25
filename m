From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PBIS AD login integration
Date: Sat, 25 Jan 2020 12:37:48 +0000
Message-ID: <78351.rc370931405@nixpkgs.nixlore.dev>
In-Reply-To: <78351.patch.e5bafdb33516@nixpkgs.nixlore.dev>
References: <78351@nixpkgs.nixlore.dev> <78351.patch.e5bafdb33516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78351#discussion_r370931405
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/pbis.nix b/nixos/modules/services/security/pbis.nix
> @@ -0,0 +1,148 @@
> [...]
> +      after = [ "network-online.target" "nscd.service" ];
> +      requires = [ "network-online.target" "nscd.service" ];
> +      wants = [ "nss-user-lookup.target" ];
> +      restartTriggers = [ config.environment.etc."nscd.conf".source ];
> +
> +      script = ''
> +        set -x
> +        # This is evil but I could not find any workaround that

If a free software project has hard coded dependencies to `/opt` I'm going to suggest we open an issue upstream. Is upstream receptive to patches which make their software more portable?
