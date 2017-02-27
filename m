From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: remove dependence on buildFHSUserEnv
Date: Mon, 27 Feb 2017 06:50:03 +0000
Message-ID: <23074.rc103144247@nixpkgs.nixlore.dev>
In-Reply-To: <23074.rc102483213@nixpkgs.nixlore.dev>
References: <23074@nixpkgs.nixlore.dev> <23074.rc102483213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23074#discussion_r103144247
X-GitHub-Login: Mic92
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

@FRidh then those people have never used something else but linux and MacOS X. On FreeBSD `bash` is installed in `/usr/local/bin` or in Solaris it is even in `/opt`.
