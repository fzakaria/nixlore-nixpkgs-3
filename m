From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyload: init at stable
Date: Tue, 25 Oct 2016 08:13:16 +0000
Message-ID: <19833.rc84850458@nixpkgs.nixlore.dev>
In-Reply-To: <19833.rc84849858@nixpkgs.nixlore.dev>
References: <19833@nixpkgs.nixlore.dev> <19833.rc84849858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19833#discussion_r84850458
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/pyload/default.nix b/pkgs/applications/networking/pyload/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    # gets merged in next release version of pyload
> +    let configParserPatch = fetchurl {
> +      url = "https://patch-diff.githubusercontent.com/raw/pyload/pyload/pull/2625.patch";
> +      sha256 = "0v8l840yxgzlbcxnm7cd4ipc52bbs798lnbyd6f9nrd85ih1nsfl";
> +    };
> +    in [configParserPatch];
> +
> +  pythonWithPkgs = (python.withPackages (ps: with ps; [

also, while not a requirement, I try to stick with the name `pythonEnv` throughout Nixpkgs when creating Python environments with packages.
