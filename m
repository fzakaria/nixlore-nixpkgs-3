From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] rust: add update script
Date: Mon, 16 Jan 2017 12:25:24 +0000
Message-ID: <21922.rc96218357@nixpkgs.nixlore.dev>
In-Reply-To: <21922.rc96215484@nixpkgs.nixlore.dev>
References: <21922@nixpkgs.nixlore.dev> <21922.rc96215484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21922#discussion_r96218357
X-GitHub-Login: globin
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

Huh, you are doing so in this line? 🤔 And cargo is using submodules.
