From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] inkscape: 0.92.5 -> 1.0
Date: Tue, 14 Apr 2020 09:46:58 +0000
Message-ID: <85169.rc408007416@nixpkgs.nixlore.dev>
In-Reply-To: <85169.rc407997300@nixpkgs.nixlore.dev>
References: <85169@nixpkgs.nixlore.dev> <85169.rc407997300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85169#discussion_r408007416
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
> @@ -59,18 +63,19 @@ stdenv.mkDerivation rec {
> [...]
> +    patchShebangs share/templates
> +    patchShebangs man/fix-roff-punct
>  
>      # Python is used at run-time to execute scripts, e.g., those from
>      # the "Effects" menu.
>      substituteInPlace src/extension/implementation/script.cpp \
> -      --replace '"python-interpreter", "python"' '"python-interpreter", "${python3Env}/bin/python"'
> +      --replace '"python3"' '"${python3Env}/bin/python"'

This also works for Linux, why do you think this works only for macOS?
