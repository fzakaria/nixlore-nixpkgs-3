From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-2.7.14: Fix #27177 and #25750
Date: Thu, 26 Apr 2018 14:42:16 +0000
Message-ID: <39555.rc184414879@nixpkgs.nixlore.dev>
In-Reply-To: <39555.rc184411220@nixpkgs.nixlore.dev>
References: <39555@nixpkgs.nixlore.dev> <39555.rc184411220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39555#discussion_r184414879
X-GitHub-Login: timokau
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

Yes, everything <= 3.6 should have this issue. I only applied the patch for 2.7 because I only need it for 2.7 (for sage) and I wanted to minimize rebuilds. Since no 3.4/3.5 software seems to need it, I don't think its strictly necessary. Should I add it to 3.4 and 3.5 anyways?
