From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aptly: add bash completion
Date: Sat, 10 Dec 2016 22:42:36 +0000
Message-ID: <21046.rc91843806@nixpkgs.nixlore.dev>
In-Reply-To: <21046.patch.b871a208e57c@nixpkgs.nixlore.dev>
References: <21046@nixpkgs.nixlore.dev> <21046.patch.b871a208e57c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21046#discussion_r91843806
X-GitHub-Login: offlinehacker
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

Can you change to `$out/share/bash-completion/completions/` please as it's more common, also look: https://github.com/NixOS/nixpkgs/issues/21053 currently installing this package on nixos would not include bash completions, as for go packages only bin is installed by default, we need something like completions output, i'm also facing the same problem.
