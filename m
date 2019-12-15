From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] certbot: 0.39.0 -> 1.0.0
Date: Sun, 15 Dec 2019 15:38:04 +0000
Message-ID: <75663.rc357986783@nixpkgs.nixlore.dev>
In-Reply-To: <75663.patch.d07796b87147@nixpkgs.nixlore.dev>
References: <75663@nixpkgs.nixlore.dev> <75663.patch.d07796b87147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75663#discussion_r357986783
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/certbot/default.nix b/pkgs/tools/admin/certbot/default.nix
> @@ -35,6 +34,7 @@ python37Packages.buildPythonApplication rec {
>    ];
>  
>    buildInputs = [ dialog ] ++ (with python37Packages; [ mock gnureadline ]);
> +  nativeBuildInputs = [ python37Packages.setuptoolsCheckHook ];

as long as `format = "setuptools";` is passed to `buildPython*` (its the default), this hook is included.
