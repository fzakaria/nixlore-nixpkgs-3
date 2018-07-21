From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] msbuild: init at 15.6
Date: Sat, 21 Jul 2018 19:41:43 +0000
Message-ID: <43680.rc204219774@nixpkgs.nixlore.dev>
In-Reply-To: <43680.rc204219699@nixpkgs.nixlore.dev>
References: <43680@nixpkgs.nixlore.dev> <43680.rc204219699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43680#discussion_r204219774
X-GitHub-Login: leo60228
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

How?
