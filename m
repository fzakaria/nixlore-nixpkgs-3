From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.inkcut: disable pythonMetadataCheckHook
Date: Thu, 31 Dec 2026 18:15:20 +0000
Message-ID: <609423.rc5111644296@nixpkgs.nixlore.dev>
In-Reply-To: <609423.patch.69a6321998fc@nixpkgs.nixlore.dev>
References: <609423@nixpkgs.nixlore.dev> <609423.patch.69a6321998fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609423#discussion_r5111644296
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231181520.jvKNwCjB0VdkNeE33_lcXQzg24oT6Lxkr5qnRQbncz0@z>

> diff --git a/pkgs/by-name/in/inkcut/package.nix b/pkgs/by-name/in/inkcut/package.nix
> @@ -56,6 +56,10 @@ python3.pkgs.buildPythonApplication rec {
>      "inkcut.preview"
>    ];
>  
> +  # Until https://github.com/inkcut/inkcut/issues/461
> +  # is resolved (likely next post-2.1.8 release)
> +  dontCheckPythonMetadata = true;

use `pyprojectVersionPatchHook` instead
