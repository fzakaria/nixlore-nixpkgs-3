From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iana-etc: 2.30 -> 20170321
Date: Tue, 21 Mar 2017 00:49:48 +0000
Message-ID: <23621.rc107051880@nixpkgs.nixlore.dev>
In-Reply-To: <23621.patch.9a7934902ec0@nixpkgs.nixlore.dev>
References: <23621@nixpkgs.nixlore.dev> <23621.patch.9a7934902ec0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23621#discussion_r107051880
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/iana-etc/default.nix b/pkgs/data/misc/iana-etc/default.nix
> @@ -1,17 +1,18 @@
> [...]
> +stdenv.mkDerivation rec {
>  
> +  name = "iana-etc-${version}";
> +  version = "20170321";
> +  
> +  phases = [ "buildPhase" ];
> +  buildInputs = [ cacert curl ];
> +  builder = ./builder.sh;

You can only access the network with a fixed output drv when sandboxing is enabled, I'm pretty sure this will fail on hydra.
