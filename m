From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] tensorman: init at 0.1.0
Date: Fri, 15 Nov 2019 11:25:20 +0000
Message-ID: <73452.rc346779313@nixpkgs.nixlore.dev>
In-Reply-To: <73452.patch.f751b3cddbc1@nixpkgs.nixlore.dev>
References: <73452@nixpkgs.nixlore.dev> <73452.patch.f751b3cddbc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73452#discussion_r346779313
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tensorman/default.nix b/pkgs/tools/misc/tensorman/default.nix
> @@ -0,0 +1,26 @@
> +#{ pkgconfig, stdenv, rustPlatform, rustc, cargo, docker, openssl, fetchzip }:
> +
> +rustPlatform.buildRustPackage rec {
> +  name = "tensorman-${version}";
> +  version = "0.1.0";
> +
> + src = fetchzip{
> +    url = "https://github.com/pop-os/tensorman/archive/master_eoan.zip";

This is going to fail after the first commit to master.
