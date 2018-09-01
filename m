From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] buildbot: Python 3 support and other improvements
Date: Sat, 01 Sep 2018 10:52:03 +0000
Message-ID: <45890.rc214510579@nixpkgs.nixlore.dev>
In-Reply-To: <45890.patch.73c523a605d4@nixpkgs.nixlore.dev>
References: <45890@nixpkgs.nixlore.dev> <45890.patch.73c523a605d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45890#discussion_r214510579
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1349,6 +1350,16 @@ in {
>  
>    bugzilla = callPackage ../development/python-modules/bugzilla { };
>  
> +  buildbot = callPackage ../development/tools/build-managers/buildbot (optionalAttrs isPy27 (with self; {
> +    astroid = astroid1;
> +    pylint = pylint1;
> +  }));

This `optionalAttrs` could then be removed.
