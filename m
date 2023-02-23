From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove NIX_CFLAGS_COMPILE where possible
Date: Thu, 23 Feb 2023 14:51:28 +0000
Message-ID: <79303.c1441923546@nixpkgs.nixlore.dev>
In-Reply-To: <79303@nixpkgs.nixlore.dev>
References: <79303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79303#issuecomment-1441923546
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell`, as a buildsystem-universal tool, provides an environment intended to be comfortable for developing the software no matter what buildsystem it uses, including the case it uses a makefile of «just install things globally» variety, and including the case of a shell script launching different build systems in different subdirectories. This is useful and important, and in conflict with the goals you describe.

An environment tuned to a specific choice of buildsystem is a useful thing, but it probably should be defined separately per-build-system, and it is a different thing from `nix-shell`. 

To go to an extreme example, we suppress some `-Werror` flags in builds in Nixpkgs instead of patching the warning reasons. Maybe we should have «DeathStation 9000» mode environments easily available, but we will not use them by default.
