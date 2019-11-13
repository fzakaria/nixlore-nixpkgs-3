From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP p11-kit: use meson
Date: Wed, 13 Nov 2019 16:02:03 +0000
Message-ID: <73341.rc345846478@nixpkgs.nixlore.dev>
In-Reply-To: <73341.rc345845809@nixpkgs.nixlore.dev>
References: <73341@nixpkgs.nixlore.dev> <73341.rc345845809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73341#discussion_r345846478
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/p11-kit/default.nix b/pkgs/development/libraries/p11-kit/default.nix
> @@ -16,17 +16,12 @@ stdenv.mkDerivation rec {
> [...]
> -    "--localstatedir=/var"
> -    "--without-trust-paths"
> +  mesonFlags = [
> +    "-Dsystem_config=${placeholder "out"}/etc"
> +    "-Dsystemd=disabled"
>    ]; # TODO: store trust anchors in a directory common to Nix and NixOS
>  
>    enableParallelBuilding = true;

So can `installFlags`. `ninja install` does not allow overriding variables.
