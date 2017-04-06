From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt58: extend darwin compatibility
Date: Thu, 06 Apr 2017 18:12:40 +0000
Message-ID: <24340.rc110230546@nixpkgs.nixlore.dev>
In-Reply-To: <24340.rc110221336@nixpkgs.nixlore.dev>
References: <24340@nixpkgs.nixlore.dev> <24340.rc110221336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24340#discussion_r110230546
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.8/qttools/default.nix b/pkgs/development/libraries/qt-5/5.8/qttools/default.nix
> @@ -1,11 +1,28 @@
> [...]
> +  patches = copyPathsToStore (readPathsFromFile ./. ./series);
>    postFixup = ''
>      moveToOutput "bin/qdbus" "$out"
>      moveToOutput "bin/qtpaths" "$out"
>    '';
> +
> +  postInstall =   ''
> +    wrapQtProgram $out/bin/qcollectiongenerator

No only the binaries that have dynamic library dependencies.
