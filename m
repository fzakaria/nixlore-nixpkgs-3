From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinycdb: init at 0.7.8
Date: Wed, 06 Feb 2019 21:51:33 +0000
Message-ID: <55279.rc254466523@nixpkgs.nixlore.dev>
In-Reply-To: <55279.rc254257961@nixpkgs.nixlore.dev>
References: <55279@nixpkgs.nixlore.dev> <55279.rc254257961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55279#discussion_r254466523
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tinycdb/default.nix b/pkgs/development/libraries/tinycdb/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  version = "0.78";
> +  outputs = [ "out" "dev" "lib" "man" ];
> +  separateDebugInfo = true;
> +  postPatch = ''
> +    substituteInPlace Makefile --replace 'prefix=/usr/local' 'prefix=$(out)'
> +  '';
> +  buildPhase = ''
> +    make staticlib sharedlib cdb-shared

I was just wondering if you could replace the buildPhase with `buildTargets = [ "staticlib" "sharedlib" "cdb-shared" ];`

Like they use here: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/browsers/chromium/browser.nix#L8
