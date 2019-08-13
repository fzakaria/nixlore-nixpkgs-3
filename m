From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] icedtea_web: 1.7.1 -> 1.8.3 (fixes CVE-2019-10185, CVE-2019-10181, CVE-2019-10182)
Date: Tue, 13 Aug 2019 21:41:47 +0000
Message-ID: <66422.rc313625625@nixpkgs.nixlore.dev>
In-Reply-To: <66422.rc313619986@nixpkgs.nixlore.dev>
References: <66422@nixpkgs.nixlore.dev> <66422.rc313619986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66422#discussion_r313625625
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/icedtea-web/default.nix b/pkgs/development/compilers/icedtea-web/default.nix
> @@ -1,38 +1,64 @@
> [...]
>  
> -  nativeBuildInputs = [ pkgconfig bc perl ];
> -  buildInputs = [ gtk2 xulrunner zip npapi_sdk ];
> +  nativeBuildInputs = [ autoreconfHook pkgconfig bc ];
> +  buildInputs = [ cargo rustc gtk2 xulrunner zip npapi_sdk ];
>  
>    preConfigure = ''
>      #patchShebangs javac.in

> There's a line commented out

I see. I was drawn to the highlighted diff rather than your comment just below that line.

That line was already there. I thought about removing it, but decided to make a little changes to the file as possible. I guess that since this PR is becoming a rewrite of the package, the commented out line can disappear too (will do).
