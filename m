From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: replace patch with patchShebangs and substituteInPlace
Date: Tue, 28 Feb 2017 08:34:46 +0000
Message-ID: <23262.rc103400403@nixpkgs.nixlore.dev>
In-Reply-To: <23262.patch.72ce3b52dca0@nixpkgs.nixlore.dev>
References: <23262@nixpkgs.nixlore.dev> <23262.patch.72ce3b52dca0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23262#discussion_r103400403
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
> @@ -21,26 +21,54 @@ stdenv.mkDerivation rec {
> [...]
>      jdk
>      zip
>      unzip
>      which
>      binutils
>    ];
>  
> +  propagatedBuildInputs = [

These don't need to be in propagatedBuildInputs, the runtime closure is computed from the paths referenced in $out.
