From: "izuk" <izuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: replace patch with patchShebangs and substituteInPlace
Date: Tue, 28 Feb 2017 14:24:30 +0000
Message-ID: <23262.rc103462699@nixpkgs.nixlore.dev>
In-Reply-To: <23262.rc103400770@nixpkgs.nixlore.dev>
References: <23262@nixpkgs.nixlore.dev> <23262.rc103400770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23262#discussion_r103462699
X-GitHub-Login: izuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
> @@ -21,26 +21,54 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  patches = [ ./bin_to_env.patch ];
> -
> -  postPatch = ''
> -    patchShebangs ./compile.sh
> -    for d in scripts src/java_tools src/test src/tools third_party/ijar/test tools; do
> +  patchPhase = ''
> +    for d in \

Changed to postPatch and replaced the verbose patchShebangs.
