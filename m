From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] BundlerEnv, now with groups and paths
Date: Mon, 29 May 2017 12:04:01 +0000
Message-ID: <25980.rc118922802@nixpkgs.nixlore.dev>
In-Reply-To: <25980.patch.998d011e426c@nixpkgs.nixlore.dev>
References: <25980@nixpkgs.nixlore.dev> <25980.patch.998d011e426c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25980#discussion_r118922802
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/bundler-env/tap-support.nix b/pkgs/development/ruby-modules/bundler-env/tap-support.nix
> @@ -0,0 +1,20 @@
> [...]
> +let
> +  withIndexes = list: genList (idx: (elemAt list idx) // {index = idx;}) (length list);
> +
> +  testLine = report: "${okStr report} ${toString report.index} ${report.description}" + testDirective report + testYaml report;
> +
> +  testDirective = report: "";
> +
> +  testYaml = report: "";

I suppose that this is WIP?
