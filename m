From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add systemd analyze test
Date: Tue, 03 Dec 2019 11:32:53 +0000
Message-ID: <74066.rc353126485@nixpkgs.nixlore.dev>
In-Reply-To: <74066.rc350378871@nixpkgs.nixlore.dev>
References: <74066@nixpkgs.nixlore.dev> <74066.rc350378871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74066#discussion_r353126485
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-analyze.nix b/nixos/tests/systemd-analyze.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +
> +    def run_systemd_analyze(args, name):
> +        tgt_dir = "systemd-analyze"
> +        machine.succeed(
> +            "systemd-analyze {} > {}/{} 2> {}/{}.err".format(
> +                " ".join(args), tgt_dir, name, tgt_dir, name
> +            )

> overly generic 

True, but cheap

> list of the "raw" commands

The replacement list loses stderr of the `dot` subcommand which does contain some data that could be in principle useful.

Also, I do want to have a subdirectory that I can copy as a whole.
