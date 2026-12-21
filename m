From: "joe-saronic" <joe-saronic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcap-cli: run all tests including those requiring git-lfs
Date: Mon, 21 Dec 2026 07:19:41 +0000
Message-ID: <560711.rc4998076000@nixpkgs.nixlore.dev>
In-Reply-To: <560711.rc4992678867@nixpkgs.nixlore.dev>
References: <560711@nixpkgs.nixlore.dev> <560711.rc4992678867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560711#discussion_r4998076000
X-GitHub-Login: joe-saronic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221071941.MKlpDRqdo5dBbUtjqe91h8l0L8rM6aD0kDV3Pp6Iqnw@z>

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

Initially I thought the LFS piece was skipped in the package because the data was large. It's actually about half the size of the source tarball, so that's not a real concern. The real reason it was probably skipped is that `fetchLFS = true;` drops the commit hash from program version information that's shown by `mcap --version` and embedded in the headers of MCAP files. Normally, `fetchFromGitHub` grabs a tarball made by `git archive`, which embeds the commit hash into `build.rs`. `fetchLFS` clones the repo instead, but also removes the `.git` directory, so version lookup by `git-rev-parse` fails.
