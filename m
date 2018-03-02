From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Cross-compiled NixOS
Date: Fri, 02 Mar 2018 00:00:09 +0000
Message-ID: <36187.rc171732032@nixpkgs.nixlore.dev>
In-Reply-To: <36187.patch.897b7c7e9b45@nixpkgs.nixlore.dev>
References: <36187@nixpkgs.nixlore.dev> <36187.patch.897b7c7e9b45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36187#discussion_r171732032
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
> @@ -30,14 +30,58 @@ let
> [...]
> +      for lib in $($patchelf --print-needed $1); do
> +        left+=("$lib" "$rpath" "$dir")
> +      done
> +    }
> +
> +    add_needed $1
> +
> +    while [ ''${#left[@]} -ne 0 ]; do

I sometimes like `while (( ''${#left[@]} )); do`
