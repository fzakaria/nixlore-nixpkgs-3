From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcap-cli: run all tests including those requiring git-lfs
Date: Mon, 21 Dec 2026 09:16:00 +0000
Message-ID: <560711.rc4999075113@nixpkgs.nixlore.dev>
In-Reply-To: <560711.rc4992678867@nixpkgs.nixlore.dev>
References: <560711@nixpkgs.nixlore.dev> <560711.rc4992678867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560711#discussion_r4999075113
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221091600.Sl-rzo6msMg4i9QrWYM8dJoKhKENWKMp8IX9-97FUew@z>

> diff --git a/pkgs/by-name/mc/mcap-cli/package.nix b/pkgs/by-name/mc/mcap-cli/package.nix
> @@ -70,12 +70,38 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +      sparseCheckout = [
> +        "go/ros/testdata"
> +        "testdata/bags"
> +        "testdata/db3"
> +        "tests/conformance/data"
> +      ];
> +      fetchLFS = true;
> +      hash = "sha256-lhErIL0hW/XFo8WWTtAc0LewtFFDzX8QvdKksngk2Ow=";

> which embeds the commit hash into `build.rs`

I'd accept that limitation, and embed a fake hash into this file in `postFetch`, and `fetchLFS`. That hash is probably only used for a `--version` output or something.
