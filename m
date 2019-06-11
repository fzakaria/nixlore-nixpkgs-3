From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bazel: 0.24.0 -> 0.26.0
Date: Tue, 11 Jun 2019 20:46:05 +0000
Message-ID: <62336.rc292652310@nixpkgs.nixlore.dev>
In-Reply-To: <62336.rc292641800@nixpkgs.nixlore.dev>
References: <62336@nixpkgs.nixlore.dev> <62336.rc292641800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62336#discussion_r292652310
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
> @@ -63,34 +93,73 @@ let
> [...]
> +    bazelTest = { name, bazelScript, workspaceDir }:
> +      runLocal name ''
> +        # set up home with pre-unpacked bazel
> +        export HOME=$(mktemp -d)
> +        # yes, this path is kinda magic. Sorry.
> +        install_dir=.cache/bazel/_bazel_nixbld
> +        mkdir -p $HOME/$install_dir
> +        cp -R ${homeDir}/$install_dir/install $HOME/$install_dir

:man_facepalming: 

Thank you for working on this @Profpatsch!!
