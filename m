From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxHeaders: 4.19.16 -> 5.5
Date: Sat, 01 Feb 2020 06:45:39 +0000
Message-ID: <78994.rc373762618@nixpkgs.nixlore.dev>
In-Reply-To: <78994.patch.330707e54dbc@nixpkgs.nixlore.dev>
References: <78994@nixpkgs.nixlore.dev> <78994.patch.330707e54dbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78994#discussion_r373762618
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel-headers/default.nix b/pkgs/os-specific/linux/kernel-headers/default.nix
> @@ -55,13 +51,9 @@ let
> [...]
>      # Some builds (e.g. KVM) want a kernel.release.
> -    + '' mkdir -p $out/include/config
> -      echo "${version}-default" > $out/include/config/kernel.release
> -    ''
> -    # These oddly named file records the `SHELL` passed, which causes bootstrap
> -    # tools run-time dependency.
>      + ''
> -      find "$out" -name '..install.cmd' -print0 | xargs -0 rm

The new `make headers_install` copies only `.h` files.
