From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pd plugins
Date: Fri, 08 Dec 2017 23:40:41 +0000
Message-ID: <32465.rc155900168@nixpkgs.nixlore.dev>
In-Reply-To: <32465.rc155891541@nixpkgs.nixlore.dev>
References: <32465@nixpkgs.nixlore.dev> <32465.rc155891541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32465#discussion_r155900168
X-GitHub-Login: orivej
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

Then fixup is right.
