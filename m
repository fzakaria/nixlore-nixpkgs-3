From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] linuxkit-builder
Date: Tue, 26 Sep 2017 20:16:35 +0000
Message-ID: <29628.rc141171044@nixpkgs.nixlore.dev>
In-Reply-To: <29628.patch.464709c48026@nixpkgs.nixlore.dev>
References: <29628@nixpkgs.nixlore.dev> <29628.patch.464709c48026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29628#discussion_r141171044
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/vpnkit/default.nix b/pkgs/applications/virtualization/vpnkit/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  rev = "db7b7b0f8147f29360d69dc81af9e2877647f0de";
> +in
> +stdenv.mkDerivation rec {
> +  name = "vpnkit-${version}";
> +  version = lib.strings.substring 0 7 rev;
> +
> +  src = fetchurl {
> +    url = https://931-58395340-gh.circle-artifacts.com/0/Users/distiller/vpnkit/vpnkit.tgz;

Maybe a comment about how this came to be?
