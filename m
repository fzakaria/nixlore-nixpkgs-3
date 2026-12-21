From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcap-cli: run all tests including those requiring git-lfs
Date: Mon, 21 Dec 2026 09:46:12 +0000
Message-ID: <560711.rc4999376763@nixpkgs.nixlore.dev>
In-Reply-To: <560711.patch.2de14bdd91be@nixpkgs.nixlore.dev>
References: <560711@nixpkgs.nixlore.dev> <560711.patch.2de14bdd91be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560711#discussion_r4999376763
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221094612.IGd5hRODMEsk6hlxCCImbff40kuZ3lglknC-sJ4zm8E@z>

> diff --git a/pkgs/by-name/mc/mcap-cli/package.nix b/pkgs/by-name/mc/mcap-cli/package.nix
> @@ -19,7 +19,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>      tag = "releases/mcap-cli/v${finalAttrs.version}";
> -    hash = "sha256-JHQwbrLkzlBO78cHcUJ/LcnF0lOAcn9JWPIWrkHKnQk=";
> +    # The tests read .bag, .db3 and .mcap fixtures that are Git LFS objects, which
> +    # a tarball carries only as pointer files.
> +    fetchLFS = true;
> +    # build.rs embeds the commit hash that `git archive` substitutes for `$Format:%H$`.
> +    postCheckout = ''
> +      sed --in-place 's/\$Format:%H\$/'"$(git -C "$out" rev-parse HEAD)"'/' "$out/rust/cli/build.rs"

`substituteInPlace` is not available here?
