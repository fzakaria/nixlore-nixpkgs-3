From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subgit: 3.1.0 -> 3.2.4
Date: Sat, 01 Apr 2017 01:48:05 +0000
Message-ID: <24519.rc109274104@nixpkgs.nixlore.dev>
In-Reply-To: <24519.patch.ecf5daa5d7db@nixpkgs.nixlore.dev>
References: <24519@nixpkgs.nixlore.dev> <24519.patch.ecf5daa5d7db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24519#discussion_r109274104
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/subgit/default.nix b/pkgs/applications/version-management/git-and-tools/subgit/default.nix
> @@ -20,7 +20,7 @@ stdenv.mkDerivation {
> [...]
>  
>    src = fetchurl {
> -    url = http://old.subgit.com/download/subgit-3.1.0.zip;
> -    sha256 = "08qhpg6y2ziwplm0z1ghh1wfp607sw4hyb53a7qzfn759j5kcdrg";
> +    url = "http://subgit.com/download/${name}.zip";
> +    sha256 = "13r6hi2zk46bs3j17anfc85kszlwliv2yc16qx834b3v4w68hajw";
>    };
> -}

There is a no newline at end of file error here.

Can you change buildInputs to nativeBuildInputs as the pkgs used is not needed for runtime
