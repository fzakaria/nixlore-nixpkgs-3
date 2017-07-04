From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maxx: init at 1.1.0
Date: Tue, 04 Jul 2017 10:18:34 +0000
Message-ID: <27096.rc125439669@nixpkgs.nixlore.dev>
In-Reply-To: <27096.patch.15ae2cbeea34@nixpkgs.nixlore.dev>
References: <27096@nixpkgs.nixlore.dev> <27096.patch.15ae2cbeea34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27096#discussion_r125439669
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/maxx/default.nix b/pkgs/desktops/maxx/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +    substituteInPlace share/misc/HOME/initMaXX-Desktop-Home.sh \
> +      --replace "cp " "cp --no-preserve=mode "
> +  '';
> +
> +  installPhase = ''
> +    maxx=$out/opt/MaXX
> +    mkdir -p $maxx $out/share

"$maxx"
