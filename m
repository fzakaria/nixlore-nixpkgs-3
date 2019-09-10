From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Multiple buildkite agent support
Date: Tue, 10 Sep 2019 03:05:22 +0000
Message-ID: <68378.rc322534871@nixpkgs.nixlore.dev>
In-Reply-To: <68378.rc322522257@nixpkgs.nixlore.dev>
References: <68378@nixpkgs.nixlore.dev> <68378.rc322522257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68378#discussion_r322534871
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
> @@ -273,6 +273,9 @@ with lib;
>      (mkRenamedOptionModule [ "networking" "extraResolvconfConf" ] [ "networking" "resolvconf" "extraConfig" ])
>      (mkRenamedOptionModule [ "networking" "resolvconfOptions" ] [ "networking" "resolvconf" "extraOptions" ])
>  
> +    # Buildkite Agent
> +    (mkRemovedOptionModule [ "services" "buildkite-agent"] "services.buildkite-agent has been moved to an attribute set at services.buildkite-agents")

I don't understand the "that needs them".

`services.buildkite-agent` doesn't exist anymore, you mean I should add those as `imports` to `nixos/modules/services/continuous-integration/buildkite-agents.nix`?
