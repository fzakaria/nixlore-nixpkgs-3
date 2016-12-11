From: "montag451" <montag451@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aptly: add bash completion
Date: Sun, 11 Dec 2016 00:00:02 +0000
Message-ID: <21046.rc91844863@nixpkgs.nixlore.dev>
In-Reply-To: <21046.rc91843806@nixpkgs.nixlore.dev>
References: <21046@nixpkgs.nixlore.dev> <21046.rc91843806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21046#discussion_r91844863
X-GitHub-Login: montag451
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/aptly/default.nix b/pkgs/tools/misc/aptly/default.nix
> @@ -1,24 +1,40 @@
> [...]
>    goDeps = ./deps.nix;
>  
>    nativeBuildInputs = [ makeWrapper ];
>  
>    postInstall = ''
>      rm $bin/bin/man
> +    mkdir -p $out/etc/bash_completion.d
> +    ln -s ${aptlyCompletionSrc}/aptly $out/etc/bash_completion.d

> Can you change to $out/share/bash-completion/completions/ please as it's more common

Sure, I will update my pull request

> currently installing this package on nixos would not include bash completions

Are you sure about that? When I install the package on NixOS the completion is working.
