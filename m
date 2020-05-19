From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fdtools: init at 2020.05.04
Date: Tue, 19 May 2020 18:46:16 +0000
Message-ID: <88014.rc427523178@nixpkgs.nixlore.dev>
In-Reply-To: <88014.patch.a45376c4c9ea@nixpkgs.nixlore.dev>
References: <88014@nixpkgs.nixlore.dev> <88014.patch.a45376c4c9ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88014#discussion_r427523178
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fdtools/default.nix b/pkgs/tools/misc/fdtools/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  version = "2020.05.04";
> +  sha256 = "0lnafcp4yipi0dl8gh33zjs8wlpz0mim8mwmiz9s49id0b0fmlla";
> +
> +in stdenv.mkDerivation {
> +  inherit pname version;
> +
> +  src = fetchurl {
> +    url = "https://code.dogmap.org/pname/releases/fdtools-${version}.tar.bz2";

should be `${pname}`, right?
