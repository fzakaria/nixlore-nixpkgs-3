From: "alfarelcynthesis" <alfarelcynthesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tauon: use finalAttrs
Date: Fri, 25 Dec 2026 17:30:25 +0000
Message-ID: <607298.rc5056300509@nixpkgs.nixlore.dev>
In-Reply-To: <607298.patch.6fcaad039cf5@nixpkgs.nixlore.dev>
References: <607298@nixpkgs.nixlore.dev> <607298.patch.6fcaad039cf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607298#discussion_r5056300509
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225173025.qyAUJ_fAvL077oiBv0puk1JGv3yh2K2GFs3gqIJtyA4@z>

> diff --git a/pkgs/by-name/ta/tauon/package.nix b/pkgs/by-name/ta/tauon/package.nix
> @@ -32,19 +32,23 @@
> [...]
>      owner = "Taiko2k";
>      repo = "Tauon";
> -    tag = "v${version}";
> +    tag = "v${finalAttrs.version}";
>      hash = "sha256-IKPNXKVI1hDrl3uJEBqYu2HU4YewaP1L0tJ6bup3YG8=";
>    };
>  
>    lrclib-solver = rustPlatform.buildRustPackage {

This should probably be defined directly in `passthru`, and then the `ln` should reference the `finalAttrs.passthru.lrclib-solver` definition. That'll mean more code movement though, so it might be best to wait for the update, not sure how well it'll rebase (up to you!).

You could, instead, rebase onto #600440, which should merge fine once that one is in. Again, up to you.
