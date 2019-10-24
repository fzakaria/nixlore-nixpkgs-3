From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] funkwhale: init at 0.20.0
Date: Thu, 24 Oct 2019 12:21:50 +0000
Message-ID: <53416.rc338540545@nixpkgs.nixlore.dev>
In-Reply-To: <53416.patch.c1f2d3dd872f@nixpkgs.nixlore.dev>
References: <53416@nixpkgs.nixlore.dev> <53416.patch.c1f2d3dd872f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53416#discussion_r338540545
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/funkwhale/default.nix b/pkgs/servers/web-apps/funkwhale/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    substituteInPlace requirements/base.txt \
> +      --replace "django-cleanup==3.2.0" django-cleanup
> +  '';
> +
> +  installPhase = ''
> +    mkdir $out
> +    cp -R ./* $out
> +    unzip ${srcs.frontend} -d $out

In nixpkgs there's a structure for $out you need to follow. And since this is a python package, you should use `buildPythonPackage` to build, which will do a lot of things automatically. See section 10.15.2.2.2 in the [Nixpkgs manual](https://nixos.org/nixpkgs/manual/#building-packages-and-applications). This way you can also specify the dependencies in the package directly.
