From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: fix darwin build on hydra
Date: Fri, 13 Jul 2018 16:48:59 +0000
Message-ID: <42832.rc202410819@nixpkgs.nixlore.dev>
In-Reply-To: <42832.patch.cd3723bd045d@nixpkgs.nixlore.dev>
References: <42832@nixpkgs.nixlore.dev> <42832.patch.cd3723bd045d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42832#discussion_r202410819
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
> @@ -56,9 +56,396 @@ stdenv.mkDerivation rec {
> [...]
> +
> +        # Removal of unused code and data at link time (can this increase binary size in some cases?).
> +        compiler_flag: "-ffunction-sections"
> +        compiler_flag: "-fdata-sections"
> +      }
> +      linking_mode_flags { mode: DYNAMIC }
> +    }
> +  '' + lib.optionalString stdenv.isLinux ''

Essentially the same file as above as far as I can see (it’s hard to diff by scrolling, but it looks like it is mostly a duplicate).
