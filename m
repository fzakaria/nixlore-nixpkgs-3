From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] optee: 4.7.0 -> 4.11.0, add new platforms
Date: Mon, 14 Dec 2026 23:00:28 +0000
Message-ID: <602133.rc4921572272@nixpkgs.nixlore.dev>
In-Reply-To: <602133.rc4907132680@nixpkgs.nixlore.dev>
References: <602133@nixpkgs.nixlore.dev> <602133.rc4907132680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602133#discussion_r4921572272
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214230028.-6zvI6jrN2v1iYWKqSN5wCeeUGugIU-vM8Y1YaQAMDk@z>

> diff --git a/pkgs/misc/optee-os/default.nix b/pkgs/misc/optee-os/default.nix
> @@ -120,28 +155,157 @@ let
> [...]
> +  opteeAltera = buildOptee {
> +    platform = "altera";
> +    extraMeta.platforms = [ "aarch64-linux" ];
> +  };
> +
> +  opteeAutomotiveRd1ae = buildOptee {
> +    platform = "automotive_rd";
> +    patches = [ ./rd1ae-max-pe-per-cpu.patch ];

If OP-TEE core team disables this platform on CI build, then I'm not sure we should be enabling it.

It might be one patch today, but if upstream aren't testing the platform, then nothing is stopping another regression.

It's a sign that this is a niche platform, and so unclear if it's unsuitable for addition to nixpkgs.
