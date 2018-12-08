From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mercurial: install zsh completions
Date: Sat, 08 Dec 2018 11:19:31 +0000
Message-ID: <51712.rc240001847@nixpkgs.nixlore.dev>
In-Reply-To: <51712.patch.3ce8b3cb3b65@nixpkgs.nixlore.dev>
References: <51712@nixpkgs.nixlore.dev> <51712.patch.3ce8b3cb3b65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51712#discussion_r240001847
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/mercurial/default.nix b/pkgs/applications/version-management/mercurial/default.nix
> @@ -50,7 +50,8 @@ in python2Packages.buildPythonApplication {
>        chmod u+x $out/share/cgi-bin/hgweb.cgi
>  
>        # install bash completion
> -      install -D -v contrib/bash_completion $out/share/bash-completion/completions/mercurial
> +      install -v -m644 -D contrib/bash_completion $out/share/bash-completion/completions/mercurial

Completion doesn't work in bash it seems, we need to copy to [`hg`,  `_hg` or `hg.bash`](https://github.com/scop/bash-completion/blob/master/bash_completion#L2052) for `bash-completion` to lazy load the file. Should probably fix it while we're here :)
