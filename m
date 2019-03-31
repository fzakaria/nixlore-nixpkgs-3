From: "groodt" <groodt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.22.0 -> 0.24.0
Date: Sun, 31 Mar 2019 11:13:33 +0000
Message-ID: <58147.rc270661381@nixpkgs.nixlore.dev>
In-Reply-To: <58147.rc270660147@nixpkgs.nixlore.dev>
References: <58147@nixpkgs.nixlore.dev> <58147.rc270660147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58147#discussion_r270661381
X-GitHub-Login: groodt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
> @@ -85,9 +90,13 @@ stdenv.mkDerivation rec {
> [...]
>      url = "https://github.com/bazelbuild/bazel/releases/download/${version}/${name}-dist.zip";
> -    sha256 = "0hannnvia8rvmi2v5d97j1f6wv0m1kxkd5hq4aqp0dqjr0ka4q38";
> +    sha256 = "11gsc00ghxqkbci8nrflkwq1lcvqawlgkaryj458b24si6bjl7b2";
>    };
>  
> +  # Necessary for the tests to pass on Darwin with sandbox enabled.
> +  # Bazel starts a local server and needs to bind a local address.
> +  __darwinAllowLocalNetworking = true;

Yes, it is inherent to Bazel. It uses a daemon for faster builds. There used to be a `--batch` option, but it is being removed: https://docs.bazel.build/versions/master/command-line-reference.html#flag--batch

The code that I looked at seems to allow the kernel to choose a random port.
