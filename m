From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] package GNOME Builder
Date: Mon, 30 Jul 2018 23:20:22 +0000
Message-ID: <44217.rc206352411@nixpkgs.nixlore.dev>
In-Reply-To: <44217.rc206350188@nixpkgs.nixlore.dev>
References: <44217@nixpkgs.nixlore.dev> <44217.rc206350188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44217#discussion_r206352411
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/gnome-builder/default.nix b/pkgs/applications/editors/gnome-builder/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +    "-Dpython_libprefix=${python3.libPrefix}"
> +    "-Dwith_clang=false"
> +  ];
> +
> +  pythonPath = with python3Packages; requiredPythonModules [ pygobject3 ];
> +
> +  preFixup = ''
> +    buildPythonPath "$out $pythonPath"

#33270 used `with python3.pkgs; makePythonPath` instead of my combination of `with python3Packages; requiredPythonModules` and the `buildPythonPath` shell function. My way is probably worse but I had thought I needed the `$program_PATH` that it built for me.

There is one tricky thing though that might force keeping this approach, I guess? We need the Python import path to include `$out/lib/python*/site-packages`, not just the site-packages directories from other Python packages, so that the gi/overrides modules that gnome-builder installs are available when it runs.

I'm not sure if there's any way to include the current derivation's $out in its own PYTHONPATH except by passing `"$out"` to `buildPythonPath`...?
