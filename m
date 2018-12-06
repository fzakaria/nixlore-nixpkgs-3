From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkadot: init at 0.2.17
Date: Thu, 06 Dec 2018 11:21:24 +0000
Message-ID: <51569.rc239416386@nixpkgs.nixlore.dev>
In-Reply-To: <51569.patch.7eb700b9a6ba@nixpkgs.nixlore.dev>
References: <51569@nixpkgs.nixlore.dev> <51569.patch.7eb700b9a6ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51569#discussion_r239416386
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/polkadot/default.nix b/pkgs/applications/altcoins/polkadot/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  name = "polkadot-${version}";
> +  version = "0.2.17";
> +
> +  src = fetchFromGitHub {
> +    owner = "paritytech";
> +    repo = "substrate";

This is confusing to me. This appears to be an entirely different repo than polkadot. What's going on?
Also, the rev looks to be different from the version string above (even though you're using rec, implying that you intended to reuse the version string?)

Can you explain what's going on so I can understand it?
