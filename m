From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gthumb: 3.6.2 -> 3.8.0
Date: Sun, 16 Jun 2019 02:14:32 +0000
Message-ID: <63180.rc294064921@nixpkgs.nixlore.dev>
In-Reply-To: <63180.rc294064755@nixpkgs.nixlore.dev>
References: <63180@nixpkgs.nixlore.dev> <63180.rc294064755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63180#discussion_r294064921
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gthumb/default.nix b/pkgs/applications/graphics/gthumb/default.nix
> @@ -1,32 +1,93 @@
> [...]
> +  mesonFlags = [
> +    "-Dlibchamplain=true"
>    ];
>  
> +  postPatch = ''
> +    chmod +x gthumb/make-gthumb-h.py
> +
> +    files=(data/gschemas/make-enums.py gthumb/make-gthumb-h.py po/make-potfiles-in.py postinstall.py gthumb/make-authors-tab.py)

:fireworks: Now I want to rewrite everything
