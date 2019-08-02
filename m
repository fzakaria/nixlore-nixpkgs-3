From: "Kiwi" <Kiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ocrmypdf: init
Date: Fri, 02 Aug 2019 21:16:00 +0000
Message-ID: <65775.rc310300396@nixpkgs.nixlore.dev>
In-Reply-To: <65775.rc310024917@nixpkgs.nixlore.dev>
References: <65775@nixpkgs.nixlore.dev> <65775.rc310024917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65775#discussion_r310300396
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

If you like I can disable them and put the comment. Should I do that instead?
