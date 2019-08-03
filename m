From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ledger-live-desktop: init at 1.12.0
Date: Sat, 03 Aug 2019 13:55:12 +0000
Message-ID: <62753.rc310352369@nixpkgs.nixlore.dev>
In-Reply-To: <62753.patch.cbf9b5df75d6@nixpkgs.nixlore.dev>
References: <62753@nixpkgs.nixlore.dev> <62753.patch.cbf9b5df75d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62753#discussion_r310352369
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/ledger-live-desktop/default.nix b/pkgs/applications/altcoins/ledger-live-desktop/default.nix
> @@ -0,0 +1,44 @@
> [...]
> + stdenv,
> + appimage-run,
> + fetchurl,
> + runtimeShell,
> +}:
> +
> +stdenv.mkDerivation rec {
> +  github-user = "LedgerHQ";

Variables should use `camelCase` (unlike package names, which use hyphens), see Nixpkgs manual: https://nixos.org/nixpkgs/manual/#sec-syntax

Also, it would make more sense to have it inlined into `url`, given this is not something that other Nixpkgs packages do.

FTR, if you are interested into something more convenient than `fetchurl` for fetching GitHub releases, it might make sense to have something like `fetchGitHubRelease` with options similar to those found in `fetchFromGitHub`.
