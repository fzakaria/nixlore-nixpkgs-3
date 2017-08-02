From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: 0.4.5 -> 0.5.3
Date: Wed, 02 Aug 2017 19:26:14 +0000
Message-ID: <27861.rc130972772@nixpkgs.nixlore.dev>
In-Reply-To: <27861.patch.3db6ea006f78@nixpkgs.nixlore.dev>
References: <27861@nixpkgs.nixlore.dev> <27861.patch.3db6ea006f78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27861#discussion_r130972772
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
> @@ -16,22 +16,25 @@ stdenv.mkDerivation rec {
> [...]
> +    sha256 = "0csk3jzi3dvs24y9cmhlsbjyfv5pqddnqqkx3ywza58b1a4cbdbn";
>    };
>  
>    sourceRoot = ".";
>  
> +  # bazel expects bash to find coreutils when starting from an empty environment
>    postPatch = ''
> +    makeWrapper "${bash}/bin/bash" "$out/bin/bash" --argv0 '$0' --prefix PATH : ${coreutils}/bin

Might make sense to hide this `$out/bin/bash` somewhere other than `$out`, which might otherwise cause confusion when using `buildEnv` and friends (since a certain other package also contains a `bin/bash` 😄)
