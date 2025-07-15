From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Tue, 15 Jul 2025 15:02:12 +0000
Message-ID: <371092.rc2207761312@nixpkgs.nixlore.dev>
In-Reply-To: <371092.patch.86ed5ad8fa13@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev> <371092.patch.86ed5ad8fa13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#discussion_r2207761312
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250715150212.S7E5bjc42rmPRLg8bPtJo8sbG8hXU9HI8ve7ysCRdZE@z>

> diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
> @@ -131,6 +131,8 @@ let
>        ""
>      else if targetPlatform.libc == "musl" then
>        "${sharedLibraryLoader}/lib/ld-musl-*"
> +    else if targetPlatform.libc == "mlibc" then
> +      "${sharedLibraryLoader}/lib/ld.so"

This path hasn't been "standardised" upstream, and might change (probably to follow musl paradigms). Would that be a breaking change in the future?
