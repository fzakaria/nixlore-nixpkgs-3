From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbox: Use python3 instead of python2
Date: Sat, 16 May 2020 22:40:09 +0000
Message-ID: <87846.rc426197419@nixpkgs.nixlore.dev>
In-Reply-To: <87846.patch.e38ef6faa07d@nixpkgs.nixlore.dev>
References: <87846@nixpkgs.nixlore.dev> <87846.patch.e38ef6faa07d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87846#discussion_r426197419
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/openbox/default.nix b/pkgs/applications/window-managers/openbox/default.nix
> @@ -22,15 +27,37 @@ stdenv.mkDerivation rec {
> [...]
> -  src = fetchurl {
> -    url = "http://openbox.org/dist/openbox/${pname}-${version}.tar.gz";
> -    sha256 = "1xvyvqxlhy08n61rjkckmrzah2si1i7nmc7s8h07riqq01vc0jlb";
> +  src = fetchFromGitHub {
> +    owner = "Mikachu";
> +    repo = "openbox";
> +    rev = "release-${version}";
> +    sha256 = "0k9ad731xf3l1zi3mf6ac80pal9azz4siwsv1zzg9qniksm2v0fn";

Stick with the release tarball, if possible.
