From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Add Go 1.13
Date: Sun, 08 Sep 2019 05:44:06 +0000
Message-ID: <68135.rc321992455@nixpkgs.nixlore.dev>
In-Reply-To: <68135.rc321395876@nixpkgs.nixlore.dev>
References: <68135@nixpkgs.nixlore.dev> <68135.rc321395876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68135#discussion_r321992455
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/ghq/default.nix b/pkgs/applications/version-management/git-and-tools/ghq/default.nix
> @@ -1,29 +1,31 @@
> [...]
>    buildFlagsArray = ''
>      -ldflags=
>        -X=main.Version=${version}
>    '';
>  
>    postInstall = ''
> -    install -m 444 -D ${src}/zsh/_ghq $bin/share/zsh/site-functions/_ghq
> +    install -m 444 -D ${src}/zsh/_ghq $out/share/zsh/site-functions/_ghq

Due to historical reasons we have `$bin` in `buildGoPackage` as `$out` contained the source code of it. At some point we got rid of the source code but kept `$bin` for compatibility reasons. We corrected this when introducing `buildGoModule`.
