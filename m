From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manual: specify interpreter in virtualenv shell
Date: Tue, 17 Dec 2019 15:28:20 +0000
Message-ID: <75822.rc358856935@nixpkgs.nixlore.dev>
In-Reply-To: <75822.patch.01591517053f@nixpkgs.nixlore.dev>
References: <75822@nixpkgs.nixlore.dev> <75822.patch.01591517053f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75822#discussion_r358856935
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1059,14 +1059,13 @@ stdenv.mkDerivation {
> [...]
>      zlib
>    ];
>  
>    shellHook = ''
>      # set SOURCE_DATE_EPOCH so that we can use python wheels
>      SOURCE_DATE_EPOCH=$(date +%s)
> -    virtualenv --no-setuptools venv
> +    virtualenv --python=python --no-setuptools venv

`${python.interpreter}` so it functions also for non-cpython
