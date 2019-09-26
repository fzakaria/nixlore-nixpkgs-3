From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tks: init at 1.0.32
Date: Thu, 26 Sep 2019 13:37:17 +0000
Message-ID: <69341.rc328617074@nixpkgs.nixlore.dev>
In-Reply-To: <69341.patch.b707da142553@nixpkgs.nixlore.dev>
References: <69341@nixpkgs.nixlore.dev> <69341.patch.b707da142553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69341#discussion_r328617074
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/tks/default.nix b/pkgs/applications/office/tks/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +  unpackPhase = "dpkg-deb -x ${src} .";
> +
> +  preConfigure = ''
> +    patchShebangs usr/bin/*
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall

That not quite true. The pre/post hooks are run by the standard builder, so if somebody wants to easily override, this is a good place to do so and for that reason they should be left in.
