From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hr: init at 1.2
Date: Fri, 24 Feb 2017 20:54:34 +0000
Message-ID: <23153.rc103031128@nixpkgs.nixlore.dev>
In-Reply-To: <23153.patch.0bc4aea966dd@nixpkgs.nixlore.dev>
References: <23153@nixpkgs.nixlore.dev> <23153.patch.0bc4aea966dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23153#discussion_r103031128
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hr/default.nix b/pkgs/applications/misc/hr/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  phases = [ "unpackPhase" "installPhase" "fixupPhase" ];
> +
> +  installPhase = ''
> +    mkdir -p $out/{bin,share}
> +    sed -i "s,PREFIX=.*,PREFIX=$out," Makefile
> +    sed -i "s,MANPREFIX=.*,MANPREFIX=$out/share," Makefile
> +    make install

Does `make PREFIX=$out MANPREFIX=$out/share install` not work?
