From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macse: init at 2.03
Date: Mon, 12 Aug 2019 16:57:49 +0000
Message-ID: <63117.rc313025770@nixpkgs.nixlore.dev>
In-Reply-To: <63117.patch.e4108becbe72@nixpkgs.nixlore.dev>
References: <63117@nixpkgs.nixlore.dev> <63117.patch.e4108becbe72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63117#discussion_r313025770
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/macse/default.nix b/pkgs/applications/science/biology/macse/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchurl, jre, makeWrapper }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "macse";
> +  version = "2.03";
> +
> +  jar = fetchurl {

Can you please use ``src``? We are using it for automated updates by a bot.
