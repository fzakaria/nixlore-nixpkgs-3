From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fontconfig: 2.12.6 -> 2.13.92
Date: Wed, 20 Nov 2019 02:21:56 +0000
Message-ID: <73795.rc348264001@nixpkgs.nixlore.dev>
In-Reply-To: <73795.rc348261646@nixpkgs.nixlore.dev>
References: <73795@nixpkgs.nixlore.dev> <73795.rc348261646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73795#discussion_r348264001
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fontconfig/default.nix b/pkgs/development/libraries/fontconfig/default.nix
> @@ -18,28 +28,47 @@ let
> [...]
> -  nativeBuildInputs = [ pkgconfig gperf libxslt ];
> -  buildInputs = [ expat ];
> +  nativeBuildInputs = [
> +    gperf
> +    libuuid
> +    libxslt
> +    pkgconfig
> +    autoreconfHook # drop with fcada522913e5e07efa6367eff87ace9f06d24c8 patch.

Well, I would expect that witout the hook, the Makefile change would just be ignored. Since it is just about building an extra test, we do not really need it.
