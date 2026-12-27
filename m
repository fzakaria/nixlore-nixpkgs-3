From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kicad-mcp-server: init at 2.10.0
Date: Sun, 27 Dec 2026 14:45:27 +0000
Message-ID: <605735.rc5066844923@nixpkgs.nixlore.dev>
In-Reply-To: <605735.patch.be06f530f303@nixpkgs.nixlore.dev>
References: <605735@nixpkgs.nixlore.dev> <605735.patch.be06f530f303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605735#discussion_r5066844923
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynng/default.nix b/pkgs/development/python-modules/pynng/default.nix
> @@ -53,6 +55,13 @@ buildPythonPackage {
>      setuptools-scm
>    ];
>  
> +  # Upstream pins setuptools only to keep the deprecated license field
> +  # working on Python 3.8.
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \

The last force push is transitioning this substitution into `pythonRelaxBuildSystem`.
