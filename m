From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl: substitute /bin/pwd with host pwd
Date: Fri, 05 Apr 2019 13:04:13 +0000
Message-ID: <58979.rc272578537@nixpkgs.nixlore.dev>
In-Reply-To: <58979.patch.d14b124662eb@nixpkgs.nixlore.dev>
References: <58979@nixpkgs.nixlore.dev> <58979.patch.d14b124662eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58979#discussion_r272578537
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/perl/default.nix b/pkgs/development/interpreters/perl/default.nix
> @@ -55,9 +56,8 @@ let
>        ++ optional crossCompiling ./MakeMaker-cross.patch;
>  
>      postPatch = ''
> -      pwd="$(type -P pwd)"
>        substituteInPlace dist/PathTools/Cwd.pm \
> -        --replace "/bin/pwd" "$pwd"
> +        --replace "/bin/pwd" "${coreutils}/bin/pwd"

Change to `$(type -P pwd`)`? That way you don't need an explicit dependency on coreutils.
