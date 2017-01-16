From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] rust: add update script
Date: Mon, 16 Jan 2017 12:07:02 +0000
Message-ID: <21922.rc96215681@nixpkgs.nixlore.dev>
In-Reply-To: <21922.patch.f2392b6608e8@nixpkgs.nixlore.dev>
References: <21922@nixpkgs.nixlore.dev> <21922.patch.f2392b6608e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21922#discussion_r96215681
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -36,23 +31,20 @@ stdenv.mkDerivation {
> [...]
>      sha256 = srcSha;
>    };
>  
> -  # We need rust to build rust. If we don't provide it, configure will try to download it.
> +  prePatch = "cd rust-src/lib/rustlib/src/rust";
> +
> +  # We need rust to build rust.
> +  # Enable vendor flag will prevent rust from downloading anything

Enable -> Enabling
