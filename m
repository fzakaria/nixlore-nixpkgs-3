From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbs: init at 1.8
Date: Tue, 04 Jul 2017 15:19:03 +0000
Message-ID: <27015.rc125495890@nixpkgs.nixlore.dev>
In-Reply-To: <27015.rc125187781@nixpkgs.nixlore.dev>
References: <27015@nixpkgs.nixlore.dev> <27015.rc125187781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27015#discussion_r125495890
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/qbs/default.nix b/pkgs/development/tools/build-managers/qbs/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  enableParallelBuilding = true;
> +
> +  buildInputs = with qt5; [
> +    qtbase
> +    qtscript
> +  ];
> +
> +  installFlags = [ "INSTALL_ROOT=$(out)" ];

I meant those in `$(out)`. Shouldn't that be `${out}`? (Given that you see nothing wrong, I am probably just unaware of something.)
