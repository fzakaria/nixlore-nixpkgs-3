From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-2.7.14: Fix #27177 and #25750
Date: Thu, 26 Apr 2018 14:31:48 +0000
Message-ID: <39555.rc184411220@nixpkgs.nixlore.dev>
In-Reply-To: <39555.patch.b645950b282a@nixpkgs.nixlore.dev>
References: <39555@nixpkgs.nixlore.dev> <39555.patch.b645950b282a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39555#discussion_r184411220
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/2.7/default.nix b/pkgs/development/interpreters/python/cpython/2.7/default.nix
> @@ -60,6 +60,24 @@ let
>  
>        ./properly-detect-curses.patch
>  
> +      # Fix python bug #27177 (https://bugs.python.org/issue27177)
> +      # The issue is that `match.group` only recognizes python integers
> +      # instead of everything taht has `__index__`.
> +      # This bug was fixed upstream, but not backported to 2.7

Do any of the other python versions (3.4, 3.5, ..) in-tree need this?
