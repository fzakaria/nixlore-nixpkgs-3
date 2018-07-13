From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: fix darwin build on hydra
Date: Fri, 13 Jul 2018 16:55:45 +0000
Message-ID: <42832.rc202412624@nixpkgs.nixlore.dev>
In-Reply-To: <42832.patch.cd3723bd045d@nixpkgs.nixlore.dev>
References: <42832@nixpkgs.nixlore.dev> <42832.patch.cd3723bd045d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42832#discussion_r202412624
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
> @@ -56,9 +56,396 @@ stdenv.mkDerivation rec {
> [...]
> +        compiler_flag: "-fdata-sections"
> +        linker_flag: "-Wl,--gc-sections"
> +      }
> +      linking_mode_flags { mode: DYNAMIC }
> +    }
> +  '');
> +
> +  osxCcWrapperFile = writeScript "osx_cc_wrapper.sh" (if stdenv.isDarwin then ''

We can’t seriously copy files verbatim into our package expressions, with legal headers even. It should be put into a (temporary if possible, well documented) file instead.
