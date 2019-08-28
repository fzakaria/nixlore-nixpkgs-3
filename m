From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i2p: 0.9.41 -> 0.9.42
Date: Wed, 28 Aug 2019 18:13:31 +0000
Message-ID: <67641.rc318723073@nixpkgs.nixlore.dev>
In-Reply-To: <67641.rc318716307@nixpkgs.nixlore.dev>
References: <67641@nixpkgs.nixlore.dev> <67641.rc318716307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67641#discussion_r318723073
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/i2p/default.nix b/pkgs/tools/networking/i2p/default.nix
> @@ -1,13 +1,16 @@
>  { stdenv, ps, coreutils, fetchurl, jdk, jre, ant, gettext, which }:
>  
>  let wrapper = stdenv.mkDerivation rec {
> -  name = "wrapper-${version}";
> +  pname = "wrapper";

Maybe it's a good idea to move Java Service Wrapper into a separate package.
