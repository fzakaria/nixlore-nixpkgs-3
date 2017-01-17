From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] rust: add update script
Date: Tue, 17 Jan 2017 07:23:50 +0000
Message-ID: <21922.rc96355105@nixpkgs.nixlore.dev>
In-Reply-To: <21922.rc96215484@nixpkgs.nixlore.dev>
References: <21922@nixpkgs.nixlore.dev> <21922.rc96215484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21922#discussion_r96355105
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/cargo.nix b/pkgs/development/compilers/rust/cargo.nix
> @@ -7,12 +7,14 @@ rustPlatform.buildRustPackage rec {
>    name = "cargo-${version}";
>    inherit version;
>  
> -  src = fetchgit {
> -    url = "https://github.com/rust-lang/cargo";
> +  src = fetchFromGitHub {

sorry mixed that up with rustc. I restored `fetchgit` for cargo even though the `rust-installer` submodule is not needed to compile cargo.
