From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustCrate: Allow version specific dependency renaming + parameter doc
Date: Thu, 09 Apr 2020 13:34:53 +0000
Message-ID: <84179.rc406207974@nixpkgs.nixlore.dev>
In-Reply-To: <84179.patch.bb660fe2284e@nixpkgs.nixlore.dev>
References: <84179@nixpkgs.nixlore.dev> <84179.patch.bb660fe2284e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84179#discussion_r406207974
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-crate/default.nix b/pkgs/build-support/rust/build-rust-crate/default.nix
> @@ -172,6 +221,7 @@ stdenv.mkDerivation (rec {
>  
>      src = crate.src or (fetchCrate { inherit (crate) crateName version sha256; });
>      name = "rust_${crate.crateName}-${crate.version}${lib.optionalString buildTests_ "-test"}";
> +    version = crate.version or null;

Is the `or null` case actually required? Do we have crates without a version? Looking one line above we are already using the version as part of the `name` attribute. I would assume it is not optional.
