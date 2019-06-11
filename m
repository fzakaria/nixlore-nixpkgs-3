From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bazel: 0.24.0 -> 0.26.0
Date: Tue, 11 Jun 2019 20:21:01 +0000
Message-ID: <62336.rc292642338@nixpkgs.nixlore.dev>
In-Reply-To: <62336.patch.5d238e45de84@nixpkgs.nixlore.dev>
References: <62336@nixpkgs.nixlore.dev> <62336.patch.5d238e45de84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62336#discussion_r292642338
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
> @@ -63,34 +93,73 @@ let
> [...]
> +        mkdir -p $HOME/$install_dir
> +        cp -R ${homeDir}/$install_dir/install $HOME/$install_dir
> +
> +        # https://stackoverflow.com/questions/47775668/bazel-how-to-skip-corrupt-installation-on-centos6
> +        # Bazel checks whether the mtime of the install dir files
> +        # is >9 years in the future, otherwise it extracts itself again.
> +        # see PosixFileMTime::IsUntampered in src/main/cpp/util
> +        # What the hell bazel.

:rofl:
