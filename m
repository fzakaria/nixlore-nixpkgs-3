From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rox-filer: init at 2.11
Date: Fri, 02 Dec 2016 14:32:26 +0000
Message-ID: <20854.rc90650754@nixpkgs.nixlore.dev>
In-Reply-To: <20854.patch.f12aa2ab439a@nixpkgs.nixlore.dev>
References: <20854@nixpkgs.nixlore.dev> <20854.patch.f12aa2ab439a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20854#discussion_r90650754
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/rox/rox-filer/default.nix b/pkgs/desktops/rox/rox-filer/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +let
> +  version = "2.11";
> +  name = "rox-filer-${version}";
> +in stdenv.mkDerivation {
> +  inherit name;
> +
> +  src = fetchurl {
> +    url = http://downloads.sourceforge.net/rox/rox-filer-2.11.tar.bz2;

Please use `mirror://sourceforge` if possible.
