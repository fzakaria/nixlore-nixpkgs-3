From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] do-agent: init at 3.5.6
Date: Fri, 27 Sep 2019 11:37:16 +0000
Message-ID: <69186.rc329030560@nixpkgs.nixlore.dev>
In-Reply-To: <69186.patch.00a54207e01a@nixpkgs.nixlore.dev>
References: <69186@nixpkgs.nixlore.dev> <69186.patch.00a54207e01a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69186#discussion_r329030560
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/do-agent.nix b/nixos/modules/services/monitoring/do-agent.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +    user = mkOption {
> +      type = types.str;
> +      default = "do-agent";
> +      description = "User account under which do-agent runs.";
> +    };
> +
> +    group = mkOption {

Is there a need for user/group to be configurable? Also try to see if `DynamicUser` works for this.
