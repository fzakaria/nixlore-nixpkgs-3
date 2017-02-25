From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hr: init at 1.2
Date: Sat, 25 Feb 2017 09:47:21 +0000
Message-ID: <23153.rc103075679@nixpkgs.nixlore.dev>
In-Reply-To: <23153.rc103031128@nixpkgs.nixlore.dev>
References: <23153@nixpkgs.nixlore.dev> <23153.rc103031128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23153#discussion_r103075679
X-GitHub-Login: matthiasbeyer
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

Nope, it gets hard assigned in the Makefile, as far as I tested it.
