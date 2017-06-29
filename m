From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buku: Enabled tests and added shell completion
Date: Thu, 29 Jun 2017 18:58:10 +0000
Message-ID: <26968.rc124885579@nixpkgs.nixlore.dev>
In-Reply-To: <26968.rc124870993@nixpkgs.nixlore.dev>
References: <26968@nixpkgs.nixlore.dev> <26968.rc124870993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26968#discussion_r124885579
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/buku/default.nix b/pkgs/applications/misc/buku/default.nix
> @@ -12,20 +11,41 @@ with pythonPackages; buildPythonApplication rec {
> [...]
> +  '';
>  
>    installPhase = ''
>      make install PREFIX=$out
> -  '';
>  
> -  doCheck = false;
> +    mkdir -p $out/share/zsh/site-functions $out/share/bash-completion/completions $out/share/fish/vendor_completions.d

https://github.com/jarun/Buku/issues/168
