From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] msbuild: init at 15.6
Date: Sat, 21 Jul 2018 19:38:48 +0000
Message-ID: <43680.rc204219699@nixpkgs.nixlore.dev>
In-Reply-To: <43680.patch.e97256adbf4d@nixpkgs.nixlore.dev>
References: <43680@nixpkgs.nixlore.dev> <43680.patch.e97256adbf4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43680#discussion_r204219699
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/msbuild/default.nix b/pkgs/development/tools/build-managers/msbuild/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  buildInputs = [ dpkg ];
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  unpackPhase = "dpkg-deb -x $src .";
> +  installPhase = "
> +    substituteInPlace usr/bin/msbuild --replace /usr/bin/mono ${mono}/bin/mono

FWIW you can do multiple replaces in one substituteInPlace.
