From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linkchecker: 9.3.1 -> 9.4.0
Date: Tue, 23 Jul 2019 09:48:52 +0000
Message-ID: <65294.rc306227877@nixpkgs.nixlore.dev>
In-Reply-To: <65294.patch.a4520359e359@nixpkgs.nixlore.dev>
References: <65294@nixpkgs.nixlore.dev> <65294.patch.a4520359e359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65294#discussion_r306227877
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/linkchecker/default.nix b/pkgs/tools/networking/linkchecker/default.nix
> @@ -1,54 +1,50 @@
> [...]
> +  #
> +  preConfigure = ''
> +    sed -i 's/^requests.*$/requests>=2.2/' requirements.txt
> +    sed -i "s/'request.*'/'requests >= 2.2'/" setup.py
> +    sed -i 's~/usr/lib/python2.7/argparse.py~~g' po/Makefile
> +  '';
>  
>    postInstall = ''

If this phase is empty, you can just get rid of it.
