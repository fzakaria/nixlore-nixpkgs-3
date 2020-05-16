From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbox: Use python3 instead of python2
Date: Sat, 16 May 2020 22:40:28 +0000
Message-ID: <87846.rc426197431@nixpkgs.nixlore.dev>
In-Reply-To: <87846.patch.e38ef6faa07d@nixpkgs.nixlore.dev>
References: <87846@nixpkgs.nixlore.dev> <87846.patch.e38ef6faa07d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87846#discussion_r426197431
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/openbox/default.nix b/pkgs/applications/window-managers/openbox/default.nix
> @@ -7,9 +8,13 @@ stdenv.mkDerivation rec {
>    version = "3.6.1";
>  
>    nativeBuildInputs = [
> +    autoconf
> +    automake
> +    libtool

Have you tried `autoreconfHook` instead?
