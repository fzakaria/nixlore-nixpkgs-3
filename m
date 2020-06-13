From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add peertube
Date: Sat, 13 Jun 2020 12:16:14 +0000
Message-ID: <84189.rc439734758@nixpkgs.nixlore.dev>
In-Reply-To: <84189.patch.c64d89faf20b@nixpkgs.nixlore.dev>
References: <84189@nixpkgs.nixlore.dev> <84189.patch.c64d89faf20b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84189#discussion_r439734758
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/peertube/default.nix b/pkgs/servers/peertube/default.nix
> @@ -0,0 +1,213 @@
> [...]
> +    # all = {
> +    #   buildInputs = [ yarn2nix-moretea.yarn2nix.src ];
> +    # };
> +    bcrypt = {
> +      buildInputs = [ nodePackages.node-pre-gyp ];
> +      postInstall = let
> +        bcrypt_lib = fetchurl {
> +          url = "https://github.com/kelektiv/node.bcrypt.js/releases/download/v3.0.7/bcrypt_lib-v3.0.7-node-v64-linux-x64-glibc.tar.gz";

Again, the package has `platforms = stdenv.lib.platforms.linux;`, but this download link and sha256 are platform specific. In this case, the release only appears to include x86_64 builds.
