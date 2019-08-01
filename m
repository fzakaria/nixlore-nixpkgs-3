From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve sequoia package expression
Date: Thu, 01 Aug 2019 14:23:52 +0000
Message-ID: <65724.rc309724465@nixpkgs.nixlore.dev>
In-Reply-To: <65724.rc309698065@nixpkgs.nixlore.dev>
References: <65724@nixpkgs.nixlore.dev> <65724.rc309698065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65724#discussion_r309724465
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sequoia/default.nix b/pkgs/tools/security/sequoia/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +  '';
> +  checkPhase = ''
> +    make check
> +  '';
> +
> +  # Python bindings are enabled by default in the source distribution
> +  installPhase = if pythonSupport then ''
> +    make PREFIX=$out PYTHONPATH=$out/lib/python3.7/site-packages:$PYTHONPATH install

Thanks.
