From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teleprompter: init at 2.3.4
Date: Mon, 20 Jan 2020 20:15:59 +0000
Message-ID: <78130.rc368712050@nixpkgs.nixlore.dev>
In-Reply-To: <78130.r345515901@nixpkgs.nixlore.dev>
References: <78130@nixpkgs.nixlore.dev> <78130.r345515901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78130#discussion_r368712050
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/telepromter/default.nix b/pkgs/applications/misc/telepromter/default.nix
> @@ -0,0 +1,42 @@
> +{ lib, stdenv, fetchurl, electron, makeDesktopItem, makeWrapper, nodePackages, autoPatchelfHook}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "telepromter";
> +  version = "2.3.4";
> +
> +  src = fetchurl {
> +    url = "https://sourceforge.net/projects/teleprompter-imaginary-films/files/${version}/imaginary-teleprompter-${version}-64bit.tar.gz";

Use `mirror://sourceforge/teleprompter-imaginary-films/${version}/imaginary-${pname}-${version}-64bit.tar.gz` instead.
