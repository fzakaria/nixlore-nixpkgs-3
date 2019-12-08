From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add systemd analyze test
Date: Sun, 08 Dec 2019 17:51:04 +0000
Message-ID: <74066.rc355203056@nixpkgs.nixlore.dev>
In-Reply-To: <74066.rc350378871@nixpkgs.nixlore.dev>
References: <74066@nixpkgs.nixlore.dev> <74066.rc350378871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74066#discussion_r355203056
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

Tried. It becomes pretty Black-fragile. Agree on the point of more comments needed.
