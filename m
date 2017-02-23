From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: remove dependence on buildFHSUserEnv
Date: Thu, 23 Feb 2017 06:29:04 +0000
Message-ID: <23074.rc102646923@nixpkgs.nixlore.dev>
In-Reply-To: <23074.rc102483213@nixpkgs.nixlore.dev>
References: <23074@nixpkgs.nixlore.dev> <23074.rc102483213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23074#discussion_r102646923
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
> @@ -13,60 +12,54 @@ let
> [...]
> +    url = "https://github.com/bazelbuild/bazel/releases/download/${version}/bazel-${version}-dist.zip";
> +    sha256 = "1fwfahkqi680zyxmdriqj603lpacyh6cg6ff25bn9bkilbfj2anm";
>    };
>  
> -in bazelBinary
> +  sourceRoot = ".";
> +
> +  patches = [ ./bin_to_env.patch ];

@benley I asked on the `conda` (a mostly Python package manager) issue tracker once if they could change to `/usr/bin/env bash` and got back 
> I've never come across a Unix system, which does not have /bin/bash installed.
> ...
> The easiest fix would be to create a link in /bin/bash to the location where bash is located on that system, I would say
