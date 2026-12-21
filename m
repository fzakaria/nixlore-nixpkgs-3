From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcap-cli: run all tests including those requiring git-lfs
Date: Mon, 21 Dec 2026 09:39:15 +0000
Message-ID: <560711.rc4999307204@nixpkgs.nixlore.dev>
In-Reply-To: <560711.rc4992678867@nixpkgs.nixlore.dev>
References: <560711@nixpkgs.nixlore.dev> <560711.rc4992678867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560711#discussion_r4999307204
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

OK If you insist on keeping that commit revision info, here's another option:

```nix
fetchFromGitHub {
  owner = ...
  repo = ...
  tag = ...
  fetchLFS = true;
  # Embed commit hash in `build.rs` the way upstream does when `git archive` runs over the repo
  postCheckout = ''
    ...
  '';
  hash = ...;
}
```
