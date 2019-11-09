From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: add support for armv7l targets
Date: Sat, 09 Nov 2019 00:41:29 +0000
Message-ID: <72480.rc344416707@nixpkgs.nixlore.dev>
In-Reply-To: <72480.patch.cfc980004cf1@nixpkgs.nixlore.dev>
References: <72480@nixpkgs.nixlore.dev> <72480.patch.cfc980004cf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72480#discussion_r344416707
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/default.nix b/pkgs/development/compilers/rust/default.nix
> @@ -5,13 +5,22 @@
> [...]
>        inherit rustc cargo;
>      };
>  
> +    toRustTarget = nixTarget: {
> +        x86_64-pc-mingw32 = "x86_64-pc-windows-gnu";
> +      }.${nixTarget} or (
> +        let
> +          armMatch = builtins.match "armv7[al]-(.*)" nixTarget;

It seems like you could make this simpler if you passed in the entire platform instead of just the config string. The platform elaboration logic has already parsed out all the components you need, so you don't need to do it again. You could then make your function more like the one previously used in `build-crate.nix`
