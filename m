From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fixes for macos
Date: Fri, 07 Apr 2017 07:58:30 +0000
Message-ID: <24700.rc110335810@nixpkgs.nixlore.dev>
In-Reply-To: <24700.patch.da1d13bc0791@nixpkgs.nixlore.dev>
References: <24700@nixpkgs.nixlore.dev> <24700.patch.da1d13bc0791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24700#discussion_r110335810
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkitgtk/2.14.nix b/pkgs/development/libraries/webkitgtk/2.14.nix
> @@ -18,12 +18,36 @@ stdenv.mkDerivation rec {
> [...]
> +  preConfigure = ''
> +    patchShebangs Tools
> +  '' + optionalString (stdenv.isDarwin) ''
> +    patch -p0 < ${./PR-152650-2.patch}
> +    patch -p0 < ${./PR-153138.patch}
> +    patch -p0 < ${./PR-157554.patch}
> +    patch -p0 < ${./PR-157574.patch}
> +  '';

Put these in `patches` and do not use the patch util manually.
