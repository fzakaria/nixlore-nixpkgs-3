From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cpython: Use optimizations, for a 25% speedup.
Date: Tue, 21 Apr 2020 06:15:55 +0000
Message-ID: <84072.rc411899127@nixpkgs.nixlore.dev>
In-Reply-To: <84072.patch.480c8d199166@nixpkgs.nixlore.dev>
References: <84072@nixpkgs.nixlore.dev> <84072.patch.480c8d199166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84072#discussion_r411899127
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/2.7/default.nix b/pkgs/development/interpreters/python/cpython/2.7/default.nix
> @@ -173,6 +178,9 @@ let
>    ++ optional stdenv.hostPlatform.isLinux "ac_cv_func_lchmod=no"
>    ++ optional static "LDFLAGS=-static";
> 
> +  # At this step because it patches the Makefile.
> +  preBuild = ''patch -p1 < ${./profile-task.patch}'';

add the patch to `patches`
