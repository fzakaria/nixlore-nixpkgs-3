From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: replace patch with patchShebangs and substituteInPlace
Date: Tue, 28 Feb 2017 08:45:37 +0000
Message-ID: <23262.rc103402165@nixpkgs.nixlore.dev>
In-Reply-To: <23262.rc103400403@nixpkgs.nixlore.dev>
References: <23262@nixpkgs.nixlore.dev> <23262.rc103400403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23262#discussion_r103402165
X-GitHub-Login: benley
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

Here is what's inside the bazel executable: https://gist.github.com/benley/38580451fdcf77631a3d6c8e50ee1d22

Perhaps we could put an unpacked copy of that in $out for nix's benefit?
