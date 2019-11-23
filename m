From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] (compilers): add version and pname
Date: Sat, 23 Nov 2019 18:58:01 +0000
Message-ID: <67284.rc349885013@nixpkgs.nixlore.dev>
In-Reply-To: <67284.rc339214979@nixpkgs.nixlore.dev>
References: <67284@nixpkgs.nixlore.dev> <67284.rc339214979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67284#discussion_r349885013
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -35,8 +35,8 @@ let
>    targetPrefix = stdenv.lib.optionalString (targetPlatform != hostPlatform)
>                                             (targetPlatform.config + "-");
>  
> -  ccVersion = (builtins.parseDrvName cc.name).version;
> -  ccName = (builtins.parseDrvName cc.name).name;
> +  ccVersion = cc.version or (builtins.parseDrvName cc.name).version;

Good point. I wonder if we should add a `lib.getPName` as well?
