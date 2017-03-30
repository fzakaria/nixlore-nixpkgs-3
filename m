From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] hdparm: 9.48 -> 9.51
Date: Thu, 30 Mar 2017 17:00:08 +0000
Message-ID: <24369.rc108980646@nixpkgs.nixlore.dev>
In-Reply-To: <24369.r30052130@nixpkgs.nixlore.dev>
References: <24369@nixpkgs.nixlore.dev> <24369.r30052130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24369#discussion_r108980646
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/hdparm/default.nix b/pkgs/os-specific/linux/hdparm/default.nix
> @@ -1,22 +1,22 @@
> [...]
> +    sha256 = "14ax5lyzhigx58ing7adbfyzisv0fqajbmzphg149rnb3s4xiyhs";
>    };
>  
> -  preBuild = ''
> -    makeFlagsArray=(sbindir=$out/sbin manprefix=$out)
> -  '';
> +  installPhase = ''
> +    make DESTDIR=$out install

You omitted `manprefix` here. This causes the manpages to be installed to `$out/usr/share/man`.
