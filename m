From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add bazel 1 for backwards compatibility
Date: Wed, 26 Feb 2020 11:41:26 +0000
Message-ID: <81033.rc384440114@nixpkgs.nixlore.dev>
In-Reply-To: <81033.rc384407883@nixpkgs.nixlore.dev>
References: <81033@nixpkgs.nixlore.dev> <81033.rc384407883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81033#discussion_r384440114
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

https://github.com/NixOS/nixpkgs/commit/ba327a54b67732a715cc4237f5de20411b635319

https://github.com/NixOS/nixpkgs/commit/950da6263f7f861246ac284e45f51ff0073e9d8d

https://github.com/NixOS/nixpkgs/commit/67904dccbb0dfc01c9f8d242db6302cbdfcdb195

https://github.com/NixOS/nixpkgs/commit/7e5b2e74b7ee31e26fb3ced45ef74758d682505a

Looks mostly like android tools, javac, and the bazel toolchain
