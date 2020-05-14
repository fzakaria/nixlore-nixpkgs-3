From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.jingoo:_1.2.18_=E2=86=92_1.3.4?=
Date: Thu, 14 May 2020 06:24:06 +0000
Message-ID: <87765.rc424896347@nixpkgs.nixlore.dev>
In-Reply-To: <87765.patch.d7e669c60f47@nixpkgs.nixlore.dev>
References: <87765@nixpkgs.nixlore.dev> <87765.patch.d7e669c60f47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87765#discussion_r424896347
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/jingoo/default.nix b/pkgs/development/ocaml-modules/jingoo/default.nix
> @@ -1,26 +1,25 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "0gciiysrjy5r4yiisc41k4h0p530yawzqnr364xg8fdkk444fgkn";
> +    sha256 = "0fsmm6wxa3axwbcgwdidik3drg754wyh2vxri2w12d662221m98s";
>    };
>  
> -  buildInputs = [ ocaml findlib ];
> -  propagatedBuildInputs = [ pcre uutf ];
> +  propagatedBuildInputs = [ menhir ppx_deriving re uutf uucp ];

`menhir` does not need to be propagated.
