From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buku{,with-server}: set `dontCheckPythonMetadata`, add configuration alias, disable failing server test
Date: Tue, 29 Dec 2026 22:02:57 +0000
Message-ID: <608405.rc5091657798@nixpkgs.nixlore.dev>
In-Reply-To: <608405.patch.4f54c1cabb00@nixpkgs.nixlore.dev>
References: <608405@nixpkgs.nixlore.dev> <608405.patch.4f54c1cabb00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608405#discussion_r5091657798
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buku/package.nix b/pkgs/by-name/bu/buku/package.nix
> @@ -40,6 +40,13 @@ buildPythonApplication (finalAttrs: {
>      setuptools
>    ];
>  
> +  # 5.1.1 has version in dist-info as 5.1
> +  dontCheckPythonMetadata = true;

use `pyprojectVersionPatchHook` instead
