From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comedilib: init at 0.11.0
Date: Sat, 23 May 2020 22:35:35 +0000
Message-ID: <84243.rc429583416@nixpkgs.nixlore.dev>
In-Reply-To: <84243.patch.01513d9e67a7@nixpkgs.nixlore.dev>
References: <84243@nixpkgs.nixlore.dev> <84243.patch.01513d9e67a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84243#discussion_r429583416
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/comedilib/default.nix b/pkgs/development/libraries/comedilib/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    patchShebangs --build doc/mkref doc/mkdr perl/Comedi.pm
> +  '';
> +  configureFlags = [
> +    "--with-udev-hotplug=${placeholder "out"}/lib"
> +    "--sysconfdir=${placeholder "out"}/etc"
> +  ];
> +
> +  doCheck = true;

I didn't see any tests being run during the build. Please remove that line.
