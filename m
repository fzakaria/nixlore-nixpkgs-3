From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cc-wrapper: Cleanup of Nix
Date: Fri, 25 Aug 2017 16:18:17 +0000
Message-ID: <28556.rc135297966@nixpkgs.nixlore.dev>
In-Reply-To: <28556.patch.df7c305c4cba@nixpkgs.nixlore.dev>
References: <28556@nixpkgs.nixlore.dev> <28556.patch.df7c305c4cba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28556#discussion_r135297966
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -314,12 +234,126 @@ stdenv.mkDerivation {
> [...]
> +
> +      ##
> +      ## Dynamic linker support
> +      ##
> +
> +      if [[ -z ''${dynamicLinker+x} ]]; then
> +        echo "Don't know the name of the dynamic linker for platform '${targetPlatform.config}', so guessing instead." >&2
> +        local dynamicLinker="${libc_lib}/lib/ld*.so.?"

Added `local` to avoid it lasting to the next phase.
