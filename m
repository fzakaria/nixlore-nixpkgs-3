From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] BundlerEnv, now with groups and paths
Date: Mon, 29 May 2017 11:58:12 +0000
Message-ID: <25980.rc118922000@nixpkgs.nixlore.dev>
In-Reply-To: <25980.patch.998d011e426c@nixpkgs.nixlore.dev>
References: <25980@nixpkgs.nixlore.dev> <25980.patch.998d011e426c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25980#discussion_r118922000
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/bundler-env/functions.nix b/pkgs/development/ruby-modules/bundler-env/functions.nix
> @@ -0,0 +1,53 @@
> [...]
> +  );
> +
> +  groupMatches = groups: attrs: (
> +  !(attrs ? "groups") ||
> +    builtins.any (gemGroup: builtins.any (group: group == gemGroup) groups) attrs.groups
> +  );
> +
> +  applyGemConfigs = attrs:

same
