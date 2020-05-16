From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbox: Use python3 instead of python2
Date: Sat, 16 May 2020 23:17:07 +0000
Message-ID: <87846.rc426199516@nixpkgs.nixlore.dev>
In-Reply-To: <87846.rc426197431@nixpkgs.nixlore.dev>
References: <87846@nixpkgs.nixlore.dev> <87846.rc426197431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87846#discussion_r426199516
X-GitHub-Login: SFrijters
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

Tried it before, but now it works. Not that I've added `python3` to nativeBuildInputs as well to allow the autoreconf to find the python interpreter to set.
