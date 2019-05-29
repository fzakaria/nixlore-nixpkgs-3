From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conmon: 0.0.1pre52_6905a4d -> 0.2.0
Date: Wed, 29 May 2019 20:29:53 +0000
Message-ID: <62213.rc288754325@nixpkgs.nixlore.dev>
In-Reply-To: <62213.patch.5c743b86a51f@nixpkgs.nixlore.dev>
References: <62213@nixpkgs.nixlore.dev> <62213.patch.5c743b86a51f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62213#discussion_r288754325
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/conmon/default.nix b/pkgs/applications/virtualization/conmon/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    repo = project;
> +    rev = "v${version}";
> +    sha256 = "08fgkbv7hq62lcq39za9pm2s2j92ismgrkvfm7acwbvajqh9syjb";
> +  };
> +
> +  nativeBuildInputs = [ git pkgconfig ];
> +  buildInputs = [ glib systemd ] ++
> +                stdenv.lib.optionals (glibc != null) [ glibc glibc.static ];

What's the intent of checking if `glibc` is null? Why do we now need the `glibc.static` input? I assume you 1) want to make the binary static (which I suppose is fine, but should be handled with a flag IMO anyway or simply enabled unilaterally in all cases with a justification), or 2) make this buildable with Musl (but that won't be possible with this change anyway AFAICS, because the `systemd` buildInput is incompatible with musl as the libc. You really should instead be using `pkgsCross` or `pkgsMusl` to use `musl` as the libc on your end as a nixpkgs *user*, and this expression should instead check `stdenv.hostPlatform.isMusl` to conditionally include things in the `buildInputs` or not)
