From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkadot: init at 0.2.17
Date: Fri, 07 Dec 2018 10:23:53 +0000
Message-ID: <51569.rc239758941@nixpkgs.nixlore.dev>
In-Reply-To: <51569.rc239416386@nixpkgs.nixlore.dev>
References: <51569@nixpkgs.nixlore.dev> <51569.rc239416386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51569#discussion_r239758941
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

Okay, so polkadot lives on the _branch_ `v0.2` -- this still means we should change the revision to some specific revision from that branch as far as I can see, right? Otherwise this will break once the branch advances.
