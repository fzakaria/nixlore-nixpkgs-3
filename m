From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build-fhs-userenv: change to using bubblewrap over chrootenv
Date: Tue, 19 Feb 2019 07:23:04 +0000
Message-ID: <55973.rc257914513@nixpkgs.nixlore.dev>
In-Reply-To: <55973.patch.6221036f13d4@nixpkgs.nixlore.dev>
References: <55973@nixpkgs.nixlore.dev> <55973.patch.6221036f13d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55973#discussion_r257914513
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv/default.nix b/pkgs/build-support/build-fhs-userenv/default.nix
> @@ -1,35 +1,80 @@
> [...]
>    chrootenv = callPackage ./chrootenv {};
>  
> -  init = run: writeScript "${name}-init" ''
> -    #! ${stdenv.shell}
> +  init = run: writeShellScriptBin "${name}-init" ''
>      for i in ${env}/* /host/*; do
>        path="/''${i##*/}"
>        [ -e "$path" ] || ${coreutils}/bin/ln -s "$i" "$path"

This can be removed I think, It should be handled by `ro_mounts` and `--ro-bind /etc /host/etc` right?
