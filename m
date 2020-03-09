From: "anmonteiro" <anmonteiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bs-platform: 7.0.1 -> 7.2.0
Date: Mon, 09 Mar 2020 14:38:12 +0000
Message-ID: <82068.rc389731690@nixpkgs.nixlore.dev>
In-Reply-To: <82068.rc389534416@nixpkgs.nixlore.dev>
References: <82068@nixpkgs.nixlore.dev> <82068.rc389534416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82068#discussion_r389731690
X-GitHub-Login: anmonteiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/bs-platform/build-bs-platform.nix b/pkgs/development/compilers/bs-platform/build-bs-platform.nix
> @@ -16,18 +16,24 @@
> [...]
> +in
> +
> +stdenv.mkDerivation rec {
>    inherit src version;
>    pname = "bs-platform";
> +
>    BS_RELEASE_BUILD = "true";
> +  BS_TRAVIS_CI = "1";

For some reason (cf https://github.com/BuckleScript/bucklescript/issues/4183) BuckleScript added yet another idiosyncrasy to its build / release process. This environment variable allows the intermediate artifacts of the stdlib to be built so that editor auto completion works, for example.
