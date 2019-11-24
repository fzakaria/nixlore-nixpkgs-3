From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblapack: 3.8.0 -> 3.9.0
Date: Sun, 24 Nov 2019 03:22:20 +0000
Message-ID: <73958.rc349901018@nixpkgs.nixlore.dev>
In-Reply-To: <73958.patch.7e44c6dee69c@nixpkgs.nixlore.dev>
References: <73958@nixpkgs.nixlore.dev> <73958.patch.7e44c6dee69c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73958#discussion_r349901018
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/liblapack/default.nix b/pkgs/development/libraries/science/math/liblapack/default.nix
> @@ -1,22 +1,25 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Reference-LAPACK";
> +    repo = "lapack";
> +    rev = "v${version}";
> +    sha256 = "0sxnc97z67i7phdmcnq8f8lmxgw10wdwvr8ami0w3pb179cgrbpb";
>    };
>  
>    buildInputs = [ gfortran cmake ];

```suggestion
  nativeBuildInputs = [ cmake ];
  buildInputs = [ gfortran ];
```
