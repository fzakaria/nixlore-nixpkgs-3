From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bs-platform: 6.2.1 -> 7.0.1
Date: Tue, 14 Jan 2020 21:09:43 +0000
Message-ID: <76104.rc366573512@nixpkgs.nixlore.dev>
In-Reply-To: <76104.patch.43c7e81076fb@nixpkgs.nixlore.dev>
References: <76104@nixpkgs.nixlore.dev> <76104.patch.43c7e81076fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76104#discussion_r366573512
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/bs-platform/default.nix b/pkgs/development/compilers/bs-platform/default.nix
> @@ -1,15 +1,39 @@
> [...]
>      description = "A JavaScript backend for OCaml focused on smooth integration and clean generated code.";
>      homepage = https://bucklescript.github.io;
>      license = licenses.lgpl3;
>      maintainers = with maintainers; [ turbomack gamb anmonteiro ];
>      platforms = platforms.all;
> +    # Currently there is an issue with aarch build in hydra
> +    # https://github.com/BuckleScript/bucklescript/issues/4091
> +    badPlatforms = [ "aarch64-linux" ];

:)
```suggestion
    badPlatforms = platforms.aarch64;
```
