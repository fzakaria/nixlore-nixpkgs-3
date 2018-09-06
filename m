From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrayfire: init at 3.6.1
Date: Thu, 06 Sep 2018 07:50:41 +0000
Message-ID: <46133.rc215526837@nixpkgs.nixlore.dev>
In-Reply-To: <46133.patch.a9563a51cac6@nixpkgs.nixlore.dev>
References: <46133@nixpkgs.nixlore.dev> <46133.patch.a9563a51cac6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46133#discussion_r215526837
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrayfire/default.nix b/pkgs/development/libraries/arrayfire/default.nix
> @@ -0,0 +1,26 @@
> +{  stdenv, lib, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +  version = "3.6.1";
> +  name = "arrayfire-${version}";
> +  src = fetchurl {
> +    url = "http://arrayfire.s3.amazonaws.com/3.6.1/ArrayFire-v3.6.1_Linux_x86_64.sh";

Looks like you can refer to `${version}` from above here
