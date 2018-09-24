From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roundcube: init at 1.3.7
Date: Mon, 24 Sep 2018 14:22:01 +0000
Message-ID: <47270.rc219854367@nixpkgs.nixlore.dev>
In-Reply-To: <47270.patch.e387f2506ba4@nixpkgs.nixlore.dev>
References: <47270@nixpkgs.nixlore.dev> <47270.patch.e387f2506ba4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47270#discussion_r219854367
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/roundcube/default.nix b/pkgs/servers/roundcube/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    url = "https://github.com/roundcube/roundcubemail/releases/download/${version}/roundcubemail-${version}-complete.tar.gz"; 
> +    sha256 = "31bd37d0f89dc634064f170c6ed8981c258754b6f81eccb59a2634b29d0bb01c";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/
> +    cp -R . $out/
> +    ln -sf /var/lib/roundcube/config/config.inc.php $out/config/config.inc.php

How about `/etc/roundcube/config.inc.php` instead? Then a module later can provide configuration for this.
