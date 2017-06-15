From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piwik & piwik service: init at 3.0.4
Date: Thu, 15 Jun 2017 20:41:40 +0000
Message-ID: <26073.rc122307897@nixpkgs.nixlore.dev>
In-Reply-To: <26073.patch.55844c8380b2@nixpkgs.nixlore.dev>
References: <26073@nixpkgs.nixlore.dev> <26073.patch.55844c8380b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26073#discussion_r122307897
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/piwik.nix b/nixos/modules/services/web-apps/piwik.nix
> @@ -0,0 +1,225 @@
> [...]
> +
> +    users.extraUsers."${user}" = {
> +      isSystemUser = true;
> +      createHome = true;
> +      home = dataDir;
> +      group  = "${user}";
> +    };
> +    users.extraGroups = [ { name = "${user}"; } ];

I think `users.extraGroups.${user} = {}` would work as well.
