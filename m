From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buku: Enabled tests and added shell completion
Date: Thu, 29 Jun 2017 17:58:39 +0000
Message-ID: <26968.rc124870993@nixpkgs.nixlore.dev>
In-Reply-To: <26968.patch.ab162eeffca4@nixpkgs.nixlore.dev>
References: <26968@nixpkgs.nixlore.dev> <26968.patch.ab162eeffca4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26968#discussion_r124870993
X-GitHub-Login: matthewbauer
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

Is there a reason make install is not installing these? Maybe open an issue if you think it should be the default.
