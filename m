From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otter-browser: init at 0.9.94
Date: Fri, 26 Jan 2018 00:57:18 +0000
Message-ID: <34275.rc164011849@nixpkgs.nixlore.dev>
In-Reply-To: <34275.patch.49d4e6c01875@nixpkgs.nixlore.dev>
References: <34275@nixpkgs.nixlore.dev> <34275.patch.49d4e6c01875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34275#discussion_r164011849
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/otter/default.nix b/pkgs/applications/networking/browsers/otter/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  buildInputs = with qt5; [ qtbase qtmultimedia qtwebengine ];
> +
> +  meta = with stdenv.lib; {
> +    license = licenses.gpl3;

Should be `gpl3Plus`. See for example https://github.com/OtterBrowser/otter-browser/blob/master/src/main.cpp#L9.
