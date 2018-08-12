From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydra: 2017-11-21 -> 2018-08-07
Date: Sun, 12 Aug 2018 07:42:34 +0000
Message-ID: <44841.rc209446125@nixpkgs.nixlore.dev>
In-Reply-To: <44841.patch.7682c2fd61ca@nixpkgs.nixlore.dev>
References: <44841@nixpkgs.nixlore.dev> <44841.patch.7682c2fd61ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44841#discussion_r209446125
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/hydra/default.nix b/pkgs/development/tools/misc/hydra/default.nix
> @@ -80,17 +87,21 @@ in releaseTools.nixBuild rec {
> [...]
> -  postUnpack = ''
> -    # Clean up when building from a working tree.
> -    (cd $sourceRoot && (git ls-files -o --directory | xargs -r rm -rfv)) || true
> -  '';
> +  nativeBuildInputs = [ autoreconfHook ];
> +
> +  patches = lib.optionals (!isGreaterNix20) [
> +    (fetchpatch {

I think it would be nice to inline a short description of this patch here.
