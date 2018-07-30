From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] package GNOME Builder
Date: Mon, 30 Jul 2018 19:37:45 +0000
Message-ID: <44217.rc206295382@nixpkgs.nixlore.dev>
In-Reply-To: <44217.patch.f2434d120855@nixpkgs.nixlore.dev>
References: <44217@nixpkgs.nixlore.dev> <44217.patch.f2434d120855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44217#discussion_r206295382
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/gnome-builder/default.nix b/pkgs/applications/editors/gnome-builder/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +  ];
> +
> +  pythonPath = with python3Packages; requiredPythonModules [ pygobject3 ];
> +
> +  preFixup = ''
> +    buildPythonPath "$out $pythonPath"
> +    gappsWrapperArgs+=(
> +      --prefix PATH : "$program_PATH"

Not sure what `$program_PATH` is for, should not fixing shebangs be enough?
