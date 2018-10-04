From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsp-plugins: init at 1.1.4
Date: Thu, 04 Oct 2018 00:30:41 +0000
Message-ID: <47694.rc222507957@nixpkgs.nixlore.dev>
In-Reply-To: <47694.rc222166473@nixpkgs.nixlore.dev>
References: <47694@nixpkgs.nixlore.dev> <47694.rc222166473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47694#discussion_r222507957
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/lsp-plugins/default.nix b/pkgs/applications/audio/lsp-plugins/default.nix
> @@ -0,0 +1,144 @@
> [...]
> +  patchPhase = ''
> +    substituteInPlace Makefile --replace "/usr/lib" "$out/lib"
> +    substituteInPlace ./include/container/jack/main.h --replace "/usr/lib" "$out/lib"
> +    substituteInPlace ./include/container/vst/main.h --replace "/usr/lib" "$out/lib"
> +  '';
> +
> +  buildPhase = "make all && make release";
> +

By default, when you set ```doCheck = true;``` it will run ```make check```. If that's not the name of the target, you can change that by setting ```checkTarget = "all-tests";``` or whatever the relevant make target is.
