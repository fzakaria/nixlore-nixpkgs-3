From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] frescobaldi: 2.0.16 -> 3.0.0; fix build
Date: Thu, 29 Mar 2018 08:21:51 +0000
Message-ID: <38028.rc177983637@nixpkgs.nixlore.dev>
In-Reply-To: <38028.patch.8446cd9c3202@nixpkgs.nixlore.dev>
References: <38028@nixpkgs.nixlore.dev> <38028.patch.8446cd9c3202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38028#discussion_r177983637
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/poppler-qt5/default.nix b/pkgs/development/python-modules/poppler-qt5/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    (fetchpatch {
> +      url = "https://github.com/wbsoft/python-poppler-qt5/commit/faf4d1308f89560b0d849671226e3080dfc72e79.patch";
> +      sha256 = "18krhh6wzsnpxzlzv02nginb1vralla8ai24zqk10nc4mj6fkj86";
> +    })
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace setup.py --replace "__POPPLER_INCLUDE_DIR__" "${poppler.dev}/include/poppler"

if you change it to `@POPPLER_INCLUDE_DIR@`, you can use `substituteAll`.
