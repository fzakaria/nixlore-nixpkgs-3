From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` with Gentoo-like use-flags
Date: Sat, 23 Feb 2019 10:53:35 +0000
Message-ID: <56227.rc259575150@nixpkgs.nixlore.dev>
In-Reply-To: <56227.patch.a043d6af4406@nixpkgs.nixlore.dev>
References: <56227@nixpkgs.nixlore.dev> <56227.patch.a043d6af4406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227#discussion_r259575150
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -0,0 +1,199 @@
> [...]
> +
> +    # Note: this can't be replaced with `apply` because we want to
> +    # keep the value as-is for references via `config.use`.
> +    extra = args.extra or (x: {});
> +  });
> +
> +  whenEnabled = args: value: lib.optionalAttrs value args;
> +  whenDisabled = args: value: lib.optionalAttrs (!value) args;

These are not used anywhere, right? Maybe add a comment explaining the argument order swap?
