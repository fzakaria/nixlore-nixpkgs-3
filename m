From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt58: extend darwin compatibility
Date: Thu, 06 Apr 2017 17:31:47 +0000
Message-ID: <24340.rc110221336@nixpkgs.nixlore.dev>
In-Reply-To: <24340.patch.775531c1e3d9@nixpkgs.nixlore.dev>
References: <24340@nixpkgs.nixlore.dev> <24340.patch.775531c1e3d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24340#discussion_r110221336
X-GitHub-Login: LnL7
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

Are these all the binaries? If so it's probably better to use a glob here so programs added in a new version are also wrapped.
