From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] csound-qt 0.9.6-beta2 -> 0.9.6-beta3, plus python-qt include changes
Date: Fri, 08 Mar 2019 20:51:48 +0000
Message-ID: <56050.rc263925821@nixpkgs.nixlore.dev>
In-Reply-To: <56050.patch.8bf0a8264205@nixpkgs.nixlore.dev>
References: <56050@nixpkgs.nixlore.dev> <56050.patch.8bf0a8264205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56050#discussion_r263925821
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/csound/csound-qt/default.nix b/pkgs/applications/audio/csound/csound-qt/default.nix
> @@ -1,42 +1,40 @@
> [...]
>  
> -  installPhase = ''
> -    mkdir -p $out
> -    cp -r bin $out
> -    make install
> +  preConfigurePhases = ["configureWorkaroundPhase"];
> +
> +  configureWorkaroundPhase = ''

It would be simpler to just use the standard `preConfigure` instead.
