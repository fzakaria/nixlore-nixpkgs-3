From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add peertube
Date: Sat, 13 Jun 2020 12:14:49 +0000
Message-ID: <84189.rc439734660@nixpkgs.nixlore.dev>
In-Reply-To: <84189.patch.c64d89faf20b@nixpkgs.nixlore.dev>
References: <84189@nixpkgs.nixlore.dev> <84189.patch.c64d89faf20b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84189#discussion_r439734660
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/peertube/default.nix b/pkgs/servers/peertube/default.nix
> @@ -0,0 +1,213 @@
> [...]
> +    };
> +
> +    sharp = {
> +      buildInputs = [ python nodePackages.node-gyp ];
> +      postInstall =
> +        let
> +          tarball = fetchurl {
> +            url = "https://github.com/lovell/sharp-libvips/releases/download/v8.8.1/libvips-8.8.1-linux-x64.tar.gz";

The package has `platforms = stdenv.lib.platforms.linux;`, but this download link and sha256 are platform specific. If we want to use prebuilt binaries for this, we'll need some extra logic to pick out the correct link and sha256 for each platform (In this case, the release does provide builds for most targets).

What is the reason for using a prebuilt binary package here instead of building it ourselves?
