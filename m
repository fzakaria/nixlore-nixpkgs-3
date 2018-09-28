From: "nek0" <nek0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] gmic_krita_qt: Init at 2.3.6
Date: Fri, 28 Sep 2018 09:10:24 +0000
Message-ID: <47442.rc221188768@nixpkgs.nixlore.dev>
In-Reply-To: <47442.rc221159877@nixpkgs.nixlore.dev>
References: <47442@nixpkgs.nixlore.dev> <47442.rc221159877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47442#discussion_r221188768
X-GitHub-Login: nek0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/gmic-qt/default.nix b/pkgs/tools/graphics/gmic-qt/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +    ln -s ${gmic-community} gmic-community
> +    cp -r ${gmic_qt} gmic_qt
> +    chmod -R +w gmic gmic_qt
> +    ln -s ${CImg} CImg
> +
> +    cp ${gmic_stdlib} gmic/src/gmic_stdlib.h
> +
> +    make -C gmic/src CImg.h gmic_stdlib.h

will do.
