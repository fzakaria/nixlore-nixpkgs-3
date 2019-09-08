From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Add Go 1.13
Date: Sun, 08 Sep 2019 18:41:04 +0000
Message-ID: <68135.rc322023325@nixpkgs.nixlore.dev>
In-Reply-To: <68135.rc321992492@nixpkgs.nixlore.dev>
References: <68135@nixpkgs.nixlore.dev> <68135.rc321992492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68135#discussion_r322023325
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/ghq/default.nix b/pkgs/applications/version-management/git-and-tools/ghq/default.nix
> @@ -1,29 +1,31 @@
> [...]
>  
>    postInstall = ''
> -    install -m 444 -D ${src}/zsh/_ghq $bin/share/zsh/site-functions/_ghq
> +    install -m 444 -D ${src}/zsh/_ghq $out/share/zsh/site-functions/_ghq
>    '';
>  
> +  patches = [
> +    ./update-xerrors-dep.patch # remove once https://github.com/motemen/ghq/pull/193 is merged

https://github.com/NixOS/nixpkgs/pull/68160
