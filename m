From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blink-qt: 7.1.3 -> 7.4.0; update dependencies
Date: Mon, 21 Dec 2026 13:25:50 +0000
Message-ID: <605391.rc5001787101@nixpkgs.nixlore.dev>
In-Reply-To: <605391.rc4999604358@nixpkgs.nixlore.dev>
References: <605391@nixpkgs.nixlore.dev> <605391.rc4999604358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605391#discussion_r5001787101
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blink-qt/package.nix b/pkgs/by-name/bl/blink-qt/package.nix
> @@ -4,23 +4,32 @@
> [...]
> +  nativeBuildInputs = [
> +    gobject-introspection
> +    qt6Packages.wrapQtAppsHook
> +    wrapGAppsHook3
> +  ];
>  
>    build-system = with python3Packages; [
>      cython_3_2

This isn't required anymore as [nothing imports cython](https://github.com/search?q=repo%3AAGProjects%2Fblink-qt+cython&type=code) in latest blink, so I removed it entirely. Sipsimple also pins cython, so I tried using the latest there, but its build fails, so we need to continue pinning that.
