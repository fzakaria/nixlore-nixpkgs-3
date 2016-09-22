From: "Jookia" <Jookia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Rfc htpdate
Date: Thu, 22 Sep 2016 04:48:22 +0000
Message-ID: <18818.rc79975652@nixpkgs.nixlore.dev>
In-Reply-To: <18818.rc79896733@nixpkgs.nixlore.dev>
References: <18818@nixpkgs.nixlore.dev> <18818.rc79896733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18818#discussion_r79975652
X-GitHub-Login: Jookia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/htpdate/default.nix b/pkgs/tools/networking/htpdate/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    "INSTALL=${coreutils}/bin/install"
> +    "STRIP=${binutils}/bin/strip"
> +    "prefix=$(out)" ];
> +
> +  meta = {
> +    description = "Utility to fetch time and set the system clock over HTTP";
> +    homepage = http://www.vervest.org/htp/;
> +    platforms = stdenv.lib.platforms.all;

Nevermind, Travis CI concludes that there's no sys/timex header which OS X doesn't have. Setting to just linux.
