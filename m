From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mkdocs-awesome-nav: fix build
Date: Thu, 31 Dec 2026 02:02:17 +0000
Message-ID: <609242.rc5105216220@nixpkgs.nixlore.dev>
In-Reply-To: <609242.patch.bc2fa837a51d@nixpkgs.nixlore.dev>
References: <609242@nixpkgs.nixlore.dev> <609242.patch.bc2fa837a51d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609242#discussion_r5105216220
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231020217.rbavLsjtyVH1VSCnWbEqV77LgIN0BzRFjQSy5jZhLek@z>

> diff --git a/pkgs/development/python-modules/mkdocs-awesome-nav/default.nix b/pkgs/development/python-modules/mkdocs-awesome-nav/default.nix
> @@ -46,6 +46,10 @@ buildPythonPackage rec {
>      pytestCheckHook
>    ];
>  
> +  pytestFlags = [
> +    "--deselect=tests/test_config.py::test_nav_item_arbitrary_dict"
> +  ];

Why not use `disabledTests` here?
