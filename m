From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pd plugins
Date: Fri, 08 Dec 2017 23:16:17 +0000
Message-ID: <32465.rc155897387@nixpkgs.nixlore.dev>
In-Reply-To: <32465.rc155891541@nixpkgs.nixlore.dev>
References: <32465@nixpkgs.nixlore.dev> <32465.rc155891541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32465#discussion_r155897387
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pd-plugins/timbreid/default.nix b/pkgs/applications/audio/pd-plugins/timbreid/default.nix
> @@ -1,30 +1,45 @@
> [...]
> +    cp -r doc/ $out/
>    '';
>  
> +  postFixup = ''
> +    mv $out/share/doc/ $out/
> +    rm -rf $out/share/
> +    '';
> +

it's actually the fixup phase that moves it from the right place to the wrong one, and this moves it back
