From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zerocool-font: init at 1.0
Date: Fri, 04 Jul 2025 02:37:51 +0000
Message-ID: <416336.rc2184168333@nixpkgs.nixlore.dev>
In-Reply-To: <416336.r2985233414@nixpkgs.nixlore.dev>
References: <416336@nixpkgs.nixlore.dev> <416336.r2985233414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416336#discussion_r2184168333
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250704023751.B_pgQbVL3zKnyMARS9zNPtDEGrYyEzaSvSdfABlrx2w@z>

> diff --git a/pkgs/by-name/ze/zerocool_ttf/package.nix b/pkgs/by-name/ze/zerocool_ttf/package.nix
> @@ -0,0 +1,32 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  fetchzip,
> +}:
> +
> +stdenvNoCC.mkDerivation {
> +  pname = "zerocool_ttf";

The conversation at https://github.com/NixOS/nixpkgs/pull/416336/files#r2144205294 might be about the same topic.

The term "_ttf" heavily relies on the current file name. If the upstream adds other font types to its assets, this naming will quickly become unsuitable. It might be better to generalize it, for example, by replacing "ttf" with "font."

While the SDL2_ttf package exists and its URL clarifies TTF (https://github.com/NixOS/nixpkgs/blob/644eba86f28cdd834afc55b55dee9cdbca410e23/pkgs/by-name/sd/SDL_ttf/package.nix#L47), this package's upstream only provides the URL `zero-cool-font`.
