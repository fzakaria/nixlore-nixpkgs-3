From: "amiloradovsky" <amiloradovsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] opencascade-occt: init at 7.3.0p2
Date: Sun, 17 Feb 2019 19:37:01 +0000
Message-ID: <55561.rc257519459@nixpkgs.nixlore.dev>
In-Reply-To: <55561.rc257517589@nixpkgs.nixlore.dev>
References: <55561@nixpkgs.nixlore.dev> <55561.rc257517589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55561#discussion_r257519459
X-GitHub-Login: amiloradovsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencascade-occt/default.nix b/pkgs/development/libraries/opencascade-occt/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +in stdenv.mkDerivation {
> +
> +  name = "opencascade-${version}${patch}";
> +
> +  src = fetchurl {
> +    name = "occt-2a8846f.tar.gz";
> +    url = "https://git.dev.opencascade.org/gitweb/?p=occt.git;a=snapshot;h=2a8846f92e43a12ed86b566de289c45eb3842d75;sf=tgz";

Reduced it down to four… There is also option to simply use the tag for the version, it's only two lines to change each time, but the version would look less standard.
