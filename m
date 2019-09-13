From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyarrow: fix build
Date: Fri, 13 Sep 2019 17:42:41 +0000
Message-ID: <68693.rc324296797@nixpkgs.nixlore.dev>
In-Reply-To: <68693.patch.5e67b340e8c1@nixpkgs.nixlore.dev>
References: <68693@nixpkgs.nixlore.dev> <68693.patch.5e67b340e8c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68693#discussion_r324296797
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyarrow/default.nix b/pkgs/development/python-modules/pyarrow/default.nix
> @@ -25,7 +25,10 @@ buildPythonPackage rec {
>      "-DCMAKE_POLICY_DEFAULT_CMP0025=NEW"
>    ];
>  
> +  # Cmake configure step will put us into the build dir

see the comment about the cmake hook. Do we need to actually run it? I fixed several cases by passing `dontUseCmakeConfigure`.
