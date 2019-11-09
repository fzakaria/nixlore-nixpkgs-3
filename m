From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: add support for armv7l targets
Date: Sat, 09 Nov 2019 04:39:12 +0000
Message-ID: <72480.rc344428780@nixpkgs.nixlore.dev>
In-Reply-To: <72480.rc344416707@nixpkgs.nixlore.dev>
References: <72480@nixpkgs.nixlore.dev> <72480.rc344416707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72480#discussion_r344428780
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

Something like this: https://github.com/lopsided98/nixpkgs/commit/249d11c89e95b7e73505c7819521d3d75867416b#diff-4100057d032c0d790107c2739448233cR8
