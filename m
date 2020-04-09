From: "kolloch" <kolloch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustCrate: Allow version specific dependency renaming + parameter doc
Date: Thu, 09 Apr 2020 22:58:08 +0000
Message-ID: <84179.rc406521756@nixpkgs.nixlore.dev>
In-Reply-To: <84179.rc406207974@nixpkgs.nixlore.dev>
References: <84179@nixpkgs.nixlore.dev> <84179.rc406207974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84179#discussion_r406521756
X-GitHub-Login: kolloch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-crate/default.nix b/pkgs/build-support/rust/build-rust-crate/default.nix
> @@ -172,6 +221,7 @@ stdenv.mkDerivation (rec {
>  
>      src = crate.src or (fetchCrate { inherit (crate) crateName version sha256; });
>      name = "rust_${crate.crateName}-${crate.version}${lib.optionalString buildTests_ "-test"}";
> +    version = crate.version or null;

I guess not. I wanted to be defensive and did not see that I could already reasonably expect the version to be required.
