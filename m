From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add bazel 1 for backwards compatibility
Date: Wed, 26 Feb 2020 11:12:57 +0000
Message-ID: <81033.rc384427070@nixpkgs.nixlore.dev>
In-Reply-To: <81033.rc384407883@nixpkgs.nixlore.dev>
References: <81033@nixpkgs.nixlore.dev> <81033.rc384407883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81033#discussion_r384427070
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/common.nix b/pkgs/development/tools/build-managers/bazel/common.nix
> @@ -0,0 +1,563 @@
> [...]
> +      srcs.io_bazel_skydoc
> +      srcs.bazel_skylib
> +      srcs.io_bazel_rules_sass
> +      srcs.platforms
> +      (if stdenv.hostPlatform.isDarwin
> +       then srcs."java_tools_javac11_darwin-${javac11}.zip"
> +       else srcs."java_tools_javac11_linux-${javac11}.zip")
> +      srcs."coverage_output_generator-v2.0.zip"

It seems like javac11 changes, but it's definitely not the only thing that's changing. Maybe this should be generated from the sources file, but I'm not quite sure how to implement that yet.
