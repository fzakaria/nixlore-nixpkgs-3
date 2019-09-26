From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tks: init at 1.0.32
Date: Thu, 26 Sep 2019 14:20:11 +0000
Message-ID: <69341.rc328640657@nixpkgs.nixlore.dev>
In-Reply-To: <69341.patch.b707da142553@nixpkgs.nixlore.dev>
References: <69341@nixpkgs.nixlore.dev> <69341.patch.b707da142553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69341#discussion_r328640657
X-GitHub-Login: Mic92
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

But then the user has to reimplement the `installPhase` as well.
Having these runHook calls is useful.
