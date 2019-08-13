From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] efivar: patch build system for reproducibility
Date: Tue, 13 Aug 2019 11:04:05 +0000
Message-ID: <66548.rc313337106@nixpkgs.nixlore.dev>
In-Reply-To: <66548.patch.f289585d5404@nixpkgs.nixlore.dev>
References: <66548@nixpkgs.nixlore.dev> <66548.patch.f289585d5404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66548#discussion_r313337106
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/efivar/default.nix b/pkgs/tools/system/efivar/default.nix
> @@ -12,6 +12,13 @@ stdenv.mkDerivation rec {
>      rev = version;
>      sha256 = "1z2dw5x74wgvqgd8jvibfff0qhwkc53kxg54v12pzymyibagwf09";
>    };
> +  patches = [
> +    (fetchurl {
> +      name = "r13y.patch";
> +      url = "https://patch-diff.githubusercontent.com/raw/rhboot/efivar/pull/133.patch";

Great work! Nice to get r13y another step forward :D

Two notes (for both @delroth and @mmahut):

1) generally we should use fetchpatch over fetchurl for patches, as it makes the patches a bit more stable
2. these pull request .patch URLs are quite unstable. As the PR branch changes, or the branch it is merged in to changes, this patch will change contents and the hash will become invalid. In this case fetching the commit's patch directly (https://github.com/delroth/efivar/commit/b81e2f7d72d79b941f71962819606b802e6e835c.patch) would be better.
