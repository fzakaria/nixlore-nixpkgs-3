From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Expose custom Rust registry versions
Date: Wed, 14 Jun 2017 22:18:30 +0000
Message-ID: <26582.rc122078811@nixpkgs.nixlore.dev>
In-Reply-To: <26582.patch.b42b6fd2b4fb@nixpkgs.nixlore.dev>
References: <26582@nixpkgs.nixlore.dev> <26582.patch.b42b6fd2b4fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26582#discussion_r122078811
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/rust-packages.nix b/pkgs/top-level/rust-packages.nix
> @@ -21,7 +22,7 @@ let
>  
>  in
>  
> -runCommand "rustRegistry-${version}-${builtins.substring 0 7 rev}" { inherit src; } ''

might be still useful to have `rev` here. This could be an optional string if `src` is not overwritten by the user.
