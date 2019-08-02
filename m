From: "Kiwi" <Kiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ocrmypdf: init
Date: Fri, 02 Aug 2019 19:59:25 +0000
Message-ID: <65775.rc310277734@nixpkgs.nixlore.dev>
In-Reply-To: <65775.rc310024917@nixpkgs.nixlore.dev>
References: <65775@nixpkgs.nixlore.dev> <65775.rc310024917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65775#discussion_r310277734
X-GitHub-Login: Kiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ocrmypdf/default.nix b/pkgs/development/python-modules/ocrmypdf/default.nix
> @@ -0,0 +1,118 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace src/ocrmypdf/leptonica.py \
> +      --replace "ffi.dlopen(find_library('lept'))" \
> +      'ffi.dlopen("${stdenv.lib.makeLibraryPath [leptonica]}/liblept${stdenv.hostPlatform.extensions.sharedLibrary}")'
> +  '';
> +
> +  doCheck = false;

I enabled them. I had them disabled because they take over 20 minutes to run and I've probably built this over a hundred times ;_;
