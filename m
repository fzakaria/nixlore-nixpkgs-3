From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Remove uses of builtins.toPath.
Date: Wed, 23 May 2018 19:23:21 +0000
Message-ID: <40937.rc190370164@nixpkgs.nixlore.dev>
In-Reply-To: <40937.rc190366359@nixpkgs.nixlore.dev>
References: <40937@nixpkgs.nixlore.dev> <40937.rc190366359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40937#discussion_r190370164
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchdocker/default.nix b/pkgs/build-support/fetchdocker/default.nix
> @@ -22,8 +22,8 @@ assert null == lib.findFirst (c: "/"==c) null (lib.stringToCharacters repository
>  assert null == lib.findFirst (c: "/"==c) null (lib.stringToCharacters imageName);
>  
>  let
> -  # Abuse `builtins.toPath` to collapse possible double slashes
> -  repoTag0 = builtins.toString (builtins.toPath "/${stripScheme registry}/${repository}/${imageName}");
> +  # Abuse paths to collapse possible double slashes
> +  repoTag0 = builtins.toString (/. + "/${stripScheme registry}/${repository}/${imageName}");

Isn't replaceStrings quite inefficient? Anyway trying to keep the changes minimal for this PR.
