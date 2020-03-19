From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psc-package: Stop using haskellPackages to build
Date: Thu, 19 Mar 2020 21:51:57 +0000
Message-ID: <82964.rc395340211@nixpkgs.nixlore.dev>
In-Reply-To: <82964.patch.4ebc22781d41@nixpkgs.nixlore.dev>
References: <82964@nixpkgs.nixlore.dev> <82964.patch.4ebc22781d41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82964#discussion_r395340211
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/purescript/psc-package/default.nix b/pkgs/development/compilers/purescript/psc-package/default.nix
> @@ -1,27 +1,56 @@
> [...]
> +    $PSC_PACKAGE --bash-completion-script $PSC_PACKAGE > $out/etc/bash_completion.d/psc-package-completion.bash
> +  '';
> +
> +  meta = with lib; {
> +    description = "A package manager for PureScript based on package sets";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ Profpatsch ];
> +    platforms = [ "x86_64-darwin" "x86_64-linux" ];

https://github.com/justinwoo/easy-purescript-nix/blob/master/psc-package-simple.nix did not contain a platforms declaration so I created this based on the releases. I'm not sure if there are any other platforms besides `"x86_64-linux"` that work with the linux64 binary download.
