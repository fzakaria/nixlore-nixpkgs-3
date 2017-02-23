From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: remove dependence on buildFHSUserEnv
Date: Thu, 23 Feb 2017 00:05:24 +0000
Message-ID: <23074.rc102607682@nixpkgs.nixlore.dev>
In-Reply-To: <23074.rc102483213@nixpkgs.nixlore.dev>
References: <23074@nixpkgs.nixlore.dev> <23074.rc102483213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23074#discussion_r102607682
X-GitHub-Login: benley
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

I wonder if the Bazel team would accept most of these changes upstream. Using `/usr/bin/env bash` seems like a pretty universally sane thing to do in place of `/bin/bash`, unless you actively distrust PATH in the environment, and bazel manages PATH itself when it sets up build sandboxes.
