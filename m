From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hr: init at 1.2
Date: Mon, 27 Feb 2017 07:44:18 +0000
Message-ID: <23153.rc103149264@nixpkgs.nixlore.dev>
In-Reply-To: <23153.rc103031128@nixpkgs.nixlore.dev>
References: <23153@nixpkgs.nixlore.dev> <23153.rc103031128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23153#discussion_r103149264
X-GitHub-Login: Mic92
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

@matthiasbeyer variables in a Makefile can be still overwritten, when in the form `KEY=<value>` via command-line.
