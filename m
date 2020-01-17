From: "mrkkrp" <mrkkrp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/buildkite-agent: move to v3
Date: Fri, 17 Jan 2020 16:31:42 +0000
Message-ID: <77950.rc368025627@nixpkgs.nixlore.dev>
In-Reply-To: <77950.patch.63c310c07eb0@nixpkgs.nixlore.dev>
References: <77950@nixpkgs.nixlore.dev> <77950.patch.63c310c07eb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77950#discussion_r368025627
X-GitHub-Login: mrkkrp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/buildkite-agent.nix b/nixos/modules/services/continuous-integration/buildkite-agent.nix
> @@ -204,38 +204,39 @@ in
>          environment = config.networking.proxy.envVars // {
>            HOME = cfg.dataDir;
>            NIX_REMOTE = "daemon";
> +          BUILDKITE_SHELL = cfg.shell;

Why not to add `shell` configuration option to the configuration file instead?
