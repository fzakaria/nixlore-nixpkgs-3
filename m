From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbox: Use python3 instead of python2
Date: Sat, 16 May 2020 23:45:35 +0000
Message-ID: <87846.rc426201135@nixpkgs.nixlore.dev>
In-Reply-To: <87846.patch.e38ef6faa07d@nixpkgs.nixlore.dev>
References: <87846@nixpkgs.nixlore.dev> <87846.patch.e38ef6faa07d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87846#discussion_r426201135
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/openbox/default.nix b/pkgs/applications/window-managers/openbox/default.nix
> @@ -7,9 +7,11 @@ stdenv.mkDerivation rec {
> [...]
>  
>    nativeBuildInputs = [
> +    autoreconfHook
>      pkgconfig
>      makeWrapper
> -    python2.pkgs.wrapPython
> +    python3.pkgs.wrapPython
> +    python3

I believe, in this case, `python3` belongs to `buildInputs`.
