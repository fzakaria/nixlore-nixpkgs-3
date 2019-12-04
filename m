From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add systemd analyze test
Date: Wed, 04 Dec 2019 16:23:07 +0000
Message-ID: <74066.rc353844262@nixpkgs.nixlore.dev>
In-Reply-To: <74066.rc350378871@nixpkgs.nixlore.dev>
References: <74066@nixpkgs.nixlore.dev> <74066.rc350378871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74066#discussion_r353844262
X-GitHub-Login: flokli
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

I don't care that much. I think it might be more readable if written more explicitly, but your call.
