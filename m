From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add systemd analyze test
Date: Wed, 04 Dec 2019 16:23:47 +0000
Message-ID: <74066.rc353844735@nixpkgs.nixlore.dev>
In-Reply-To: <74066.rc350379289@nixpkgs.nixlore.dev>
References: <74066@nixpkgs.nixlore.dev> <74066.rc350379289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74066#discussion_r353844735
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-analyze.nix b/nixos/tests/systemd-analyze.nix
> @@ -0,0 +1,41 @@
> [...]
> +        run_systemd_analyze(["blame"], "blame.txt")
> +        run_systemd_analyze(["critical-chain"], "critical-chain.txt")
> +        run_systemd_analyze(["dot"], "dependencies.dot")
> +        run_systemd_analyze(["plot"], "systemd-analyze.svg")
> +
> +    with subtest("Install the resulting data"):
> +        machine.copy_from_vm("systemd-analyze", "")
> +        machine.copy_from_vm("systemd-analyze/systemd-analyze.svg", "")

In that case, more comments and less abstractions would help understanding it ;-)
