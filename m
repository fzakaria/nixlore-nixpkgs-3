From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] csound-qt 0.9.6-beta2 -> 0.9.6-beta3, plus python-qt include changes
Date: Sat, 09 Mar 2019 18:39:38 +0000
Message-ID: <56050.rc264009756@nixpkgs.nixlore.dev>
In-Reply-To: <56050.rc264004507@nixpkgs.nixlore.dev>
References: <56050@nixpkgs.nixlore.dev> <56050.rc264004507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56050#discussion_r264009756
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/csound/csound-qt/default.nix b/pkgs/applications/audio/csound/csound-qt/default.nix
> @@ -1,42 +1,40 @@
> [...]
> -  installPhase = ''
> -    mkdir -p $out
> -    cp -r bin $out
> -    make install
> +  preConfigurePhases = ["configureWorkaroundPhase"];
> +
> +  configureWorkaroundPhase = ''
> +    export qmakeFlags="$qmakeFlags INSTALL_DIR=$out SHARE_DIR=$out/share"

Thanks, it was exactly this out variable that was giving me headaches!
