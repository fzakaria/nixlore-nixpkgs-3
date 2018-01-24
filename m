From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] screenkey: init at 0.9
Date: Wed, 24 Jan 2018 07:29:41 +0000
Message-ID: <34167.rc163470236@nixpkgs.nixlore.dev>
In-Reply-To: <34167.rc163303905@nixpkgs.nixlore.dev>
References: <34167@nixpkgs.nixlore.dev> <34167.rc163303905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34167#discussion_r163470236
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/screenkey/default.nix b/pkgs/applications/video/screenkey/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  ];
> +
> +  propagatedBuildInputs = [
> +    pygtk
> +  ];
> +
> +  makeWrapperArgs = [
> +    "--set LD_LIBRARY_PATH ${libX11}/lib:${libXtst}/lib"

`.so` can be replaced with `${stdenv.hostPlatform.extensions.sharedLibrary}`
