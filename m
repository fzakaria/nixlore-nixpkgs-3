From: "joe-saronic" <joe-saronic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcap-cli: run all tests including those requiring git-lfs
Date: Mon, 21 Dec 2026 09:29:36 +0000
Message-ID: <560711.rc4999211182@nixpkgs.nixlore.dev>
In-Reply-To: <560711.rc4992678867@nixpkgs.nixlore.dev>
References: <560711@nixpkgs.nixlore.dev> <560711.rc4992678867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560711#discussion_r4999211182
X-GitHub-Login: joe-saronic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221092936.cwZBl2gH9033hSDXBkd4T1XTIqHFQ2G2imD_obm5yfE@z>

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

Because the output of the program can change when the hash changes, even if the version does not. But why not just use the real hash? If you want, I can get rid of the passthru tests in favor of just including the LFS directly, not skipping any tests, and using the real hash all at the same time.
