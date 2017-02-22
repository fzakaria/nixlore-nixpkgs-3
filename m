From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: remove dependence on buildFHSUserEnv
Date: Wed, 22 Feb 2017 15:05:16 +0000
Message-ID: <23074.rc102483213@nixpkgs.nixlore.dev>
In-Reply-To: <23074.patch.59bb3d1f3f49@nixpkgs.nixlore.dev>
References: <23074@nixpkgs.nixlore.dev> <23074.patch.59bb3d1f3f49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23074#discussion_r102483213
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

The patch is quite big. Would it make sense to manage this patch external in a git like we do [for](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/ruby/default.nix#L14) [ruby](https://github.com/zimbatm/rubygems/compare/v2.6.6...v2.6.6-nix.patch) to make rebasing easier?
