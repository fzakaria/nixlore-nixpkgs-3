From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] common-updater-scripts: add mark-broken script
Date: Thu, 16 Apr 2020 00:54:44 +0000
Message-ID: <85337.rc409218094@nixpkgs.nixlore.dev>
In-Reply-To: <85337.rc409215693@nixpkgs.nixlore.dev>
References: <85337@nixpkgs.nixlore.dev> <85337.rc409215693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85337#discussion_r409218094
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/common-updater/scripts/mark-broken b/pkgs/common-updater/scripts/mark-broken
> @@ -0,0 +1,86 @@
> [...]
> +
> +if [ -z $newValue ]; then
> +  newValue="true"
> +fi
> +
> +nixFile=$(nix-instantiate --eval --json -E "with import ./. {}; (builtins.unsafeGetAttrPos \"description\" $attr.meta).file" | jq -r .)
> +if [[ ! -f "$nixFile" ]]; then
> +    die "Couldn't evaluate 'builtins.unsafeGetAttrPos \"meta\" $attr' to locate the .nix file!"

There is `<pkg>.meta.position`, but that doesn't work for things like [`cargo-download`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/package-management/cargo-download/default.nix) which returns `pkgs/build-support/rust/build-rust-crate/default.nix:224` (and includes the line number, which would need to be stripped out).
