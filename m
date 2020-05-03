From: "ktor" <ktor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cnijfilter2: 5.70 -> 5.90
Date: Sun, 03 May 2020 16:23:29 +0000
Message-ID: <86635.rc419126133@nixpkgs.nixlore.dev>
In-Reply-To: <86635.rc419122842@nixpkgs.nixlore.dev>
References: <86635@nixpkgs.nixlore.dev> <86635.rc419122842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86635#discussion_r419126133
X-GitHub-Login: ktor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/cnijfilter2/default.nix b/pkgs/misc/cups/drivers/cnijfilter2/default.nix
> @@ -4,11 +4,11 @@
> [...]
>  
> -  version = "5.70";
> +  version = "5.90";
>  
>    src = fetchzip {
> -    url = "http://gdlp01.c-wss.com/gds/0/0100009930/01/cnijfilter2-source-5.70-1.tar.gz";
> -    sha256 = "045zjsmaidn1m44ki6m1018gjzbj77gm234n5i2lshxpbzpyh0is";
> +    url = "http://gdlp01.c-wss.com/gds/4/0100010484/01/cnijfilter2-source-5.90-1.tar.gz";

Hi Pavol,

happy to use https protocol instead of http, thank you for the notice!

Unfortunately version is not the only string that differs in the url. First url has "0/0100009930/01" string in it and the second has "4/0100010484/01". What is the benefit of interpolating the version/pname variables in url that must change as a whole when new version is published?
