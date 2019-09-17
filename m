From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mle: init at 1.4.1
Date: Tue, 17 Sep 2019 09:31:48 +0000
Message-ID: <68949.rc325070247@nixpkgs.nixlore.dev>
In-Reply-To: <68949.patch.c7a92135050a@nixpkgs.nixlore.dev>
References: <68949@nixpkgs.nixlore.dev> <68949.patch.c7a92135050a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68949#discussion_r325070247
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/mle/default.nix b/pkgs/applications/editors/mle/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    substituteInPlace Makefile --replace "-llua5.3" "-llua";
> +    substituteInPlace mle.h    --replace "<lua5.3/" "<";
> +  '';
> +
> +  buildInputs = [ termbox pcre uthash lua5_3 ];
> +
> +  doCheck = true;
> +  checkPhase = "make test";

I believe this should be the default checkPhase
