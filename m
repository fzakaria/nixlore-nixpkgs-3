From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-lfs: 1.3.1 -> 2.0.2
Date: Tue, 18 Apr 2017 18:27:07 +0000
Message-ID: <25004.rc112029301@nixpkgs.nixlore.dev>
In-Reply-To: <25004.rc112025947@nixpkgs.nixlore.dev>
References: <25004@nixpkgs.nixlore.dev> <25004.rc112025947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25004#discussion_r112029301
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-lfs/default.nix b/pkgs/applications/version-management/git-lfs/default.nix
> @@ -2,29 +2,27 @@
> [...]
> +    pushd go/src/github.com/git-lfs/git-lfs
>        go generate ./commands
>      popd
>    '';
>  
>    postInstall = ''
> -    rm -v $bin/bin/{man,script}
> +    rm -v $bin/bin/{man,script,genmakefile}

Are you sure?  This is an executable that (as far as I can tell) is responsible for generating the manpages.
