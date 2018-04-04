From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbstripout: fix tests
Date: Wed, 04 Apr 2018 18:21:36 +0000
Message-ID: <38370.rc179237521@nixpkgs.nixlore.dev>
In-Reply-To: <38370.patch.caf87949107d@nixpkgs.nixlore.dev>
References: <38370@nixpkgs.nixlore.dev> <38370.patch.caf87949107d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38370#discussion_r179237521
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/nbstripout/default.nix b/pkgs/applications/version-management/nbstripout/default.nix
> @@ -12,11 +12,30 @@ buildPythonApplication rec {
> [...]
> +    (
> +      # Fix git diff tests by using --no-index.
> +      # See: https://github.com/kynan/nbstripout/issues/74
> +      #
> +      # Remove this patch once the pull request has been merged and a new
> +      # release made.
> +      fetchurl {
> +        url = "https://github.com/kynan/nbstripout/compare/1056b101a0ecf40d7c8722f95632f8c37c9c7fb4...03e28424fb788dd09a95e99814977b0d0846c0b4.patch";

Maybe the following url instead?
https://github.com/jluttine/nbstripout/commit/03e28424fb788dd09a95e99814977b0d0846c0b4.patch
