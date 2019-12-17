From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] BuildRustCrate: Fixing compilation issue on Darwin
Date: Tue, 17 Dec 2019 20:09:40 +0000
Message-ID: <74664.rc359003756@nixpkgs.nixlore.dev>
In-Reply-To: <74664.patch.faafc7cd3924@nixpkgs.nixlore.dev>
References: <74664@nixpkgs.nixlore.dev> <74664.patch.faafc7cd3924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74664#discussion_r359003756
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-crate/default.nix b/pkgs/build-support/rust/build-rust-crate/default.nix
> @@ -94,6 +97,7 @@ stdenv.mkDerivation (rec {
>      name = "rust_${crate.crateName}-${crate.version}";
>      depsBuildBuild = [ rust stdenv.cc ];
>      buildInputs = (crate.buildInputs or []) ++ buildInputs_;
> +    dontStrip = stdenv.hostPlatform.isDarwin;

could you add a comment linking to the issue in case we ever revisit this
