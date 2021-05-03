From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildkite-agent-metrics: init at 5.1.0
Date: Mon, 03 May 2021 13:56:59 +0000
Message-ID: <69074.rc625103921@nixpkgs.nixlore.dev>
In-Reply-To: <69074.patch.32144013c0e1@nixpkgs.nixlore.dev>
References: <69074@nixpkgs.nixlore.dev> <69074.patch.32144013c0e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69074#discussion_r625103921
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/buildkite-agent-metrics/default.nix b/pkgs/servers/monitoring/buildkite-agent-metrics/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  in ''
> +    -ldflags=
> +       -X ${t}.Version=${version}
> +       -X ${t}.Revision=unknown
> +       -X ${t}.Branch=unknown
> +       -X ${t}.BuildUser=nix@nixpkgs
> +       -X ${t}.BuildDate=unknown
> +       -X ${t}.GoVersion=${lib.getVersion go}

Does a multi-line string actually work for this field?
