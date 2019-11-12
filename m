From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: add support for armv7l targets
Date: Tue, 12 Nov 2019 19:41:15 +0000
Message-ID: <72480.rc345406652@nixpkgs.nixlore.dev>
In-Reply-To: <72480.rc344416707@nixpkgs.nixlore.dev>
References: <72480@nixpkgs.nixlore.dev> <72480.rc344416707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72480#discussion_r345406652
X-GitHub-Login: urbas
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

I'll apply the fixes @lopsided98 recommended.
