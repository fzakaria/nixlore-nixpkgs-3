From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notion: 3-2017050501 -> 3-2019050101
Date: Fri, 17 Jan 2020 03:55:17 +0000
Message-ID: <77855.rc367759257@nixpkgs.nixlore.dev>
In-Reply-To: <77855.patch.87394750e469@nixpkgs.nixlore.dev>
References: <77855@nixpkgs.nixlore.dev> <77855.patch.87394750e469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77855#discussion_r367759257
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/notion/default.nix b/pkgs/applications/window-managers/notion/default.nix
> @@ -1,45 +1,46 @@
> [...]
>      wrapProgram $out/bin/notion \
>        --prefix PATH ":" "${xmessage}/bin:${xterm}/bin" \
>    '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Tiling tabbed window manager, follow-on to the ion window manager";
> +    homepage = "https://notionwm.net/";
> +    license   = licenses.notion_lgpl; # notion4 will be fully LGPL

This version of notion appears to be using the standard LGPL 2.1. Please change this accordingly and drop the custom one from licenses.nix.
