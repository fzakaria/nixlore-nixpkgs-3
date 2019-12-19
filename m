From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fprintd, libfprint : update to 1.90.1
Date: Thu, 19 Dec 2019 22:56:30 +0000
Message-ID: <75435.rc360159007@nixpkgs.nixlore.dev>
In-Reply-To: <75435.rc359829703@nixpkgs.nixlore.dev>
References: <75435@nixpkgs.nixlore.dev> <75435.rc359829703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75435#discussion_r360159007
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/fprintd/default.nix b/pkgs/tools/security/fprintd/default.nix
> @@ -47,13 +45,28 @@ stdenv.mkDerivation rec {
>      libfprint
>    ];
>  
> +  preConfigure = "./autogen.sh";
> +
> +  postPatch = ''
> +    substituteInPlace tests/fprintd.py \

It did not work (test fails like there was no shebang substitutes), am I missing something ?
