From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] screenkey: init at 0.9
Date: Mon, 22 Jan 2018 22:41:39 +0000
Message-ID: <34167.rc163091169@nixpkgs.nixlore.dev>
In-Reply-To: <34167.patch.d1fbbb09bf52@nixpkgs.nixlore.dev>
References: <34167@nixpkgs.nixlore.dev> <34167.patch.d1fbbb09bf52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34167#discussion_r163091169
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/screenkey/default.nix b/pkgs/applications/video/screenkey/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  makeWrapperArgs = [
> +    "--set LD_LIBRARY_PATH ${libX11}/lib:${libXtst}/lib"
> +  ];
> +
> +  meta = with lib; {
> +    homepage = https://www.thregr.org/~wavexx/software/screenkey/;
> +    description = "A screencast tool to display your keys inspired by Screenflick";
> +    license = licenses.gpl3;

This should be `gpl3Plus`.
