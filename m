From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: replace patch with patchShebangs and substituteInPlace
Date: Tue, 28 Feb 2017 08:37:11 +0000
Message-ID: <23262.rc103400770@nixpkgs.nixlore.dev>
In-Reply-To: <23262.patch.72ce3b52dca0@nixpkgs.nixlore.dev>
References: <23262@nixpkgs.nixlore.dev> <23262.patch.72ce3b52dca0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23262#discussion_r103400770
X-GitHub-Login: globin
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

I'd generally prefer sticking to `postPatch` so that you can add patches if necessary and don't have to change `patchPhase` to `postPatch` again.

Is it so much slower to run `patchShebangs .` vs this whole lot? Might not be worth it and makes you need to check this each time when updating if some more shebangs need patching.
