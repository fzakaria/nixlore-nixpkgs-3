From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinycdb: init at 0.7.8
Date: Wed, 06 Feb 2019 12:52:01 +0000
Message-ID: <55279.rc254257961@nixpkgs.nixlore.dev>
In-Reply-To: <55279.patch.10de850595f7@nixpkgs.nixlore.dev>
References: <55279@nixpkgs.nixlore.dev> <55279.patch.10de850595f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55279#discussion_r254257961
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

Anyone know the status of this? https://github.com/NixOS/nixpkgs/issues/28047
