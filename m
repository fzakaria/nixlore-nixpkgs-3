From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.i3pystatus: drop praw
Date: Wed, 03 Jul 2019 00:12:30 +0000
Message-ID: <64103.rc299732341@nixpkgs.nixlore.dev>
In-Reply-To: <64103.patch.b247ffdf7667@nixpkgs.nixlore.dev>
References: <64103@nixpkgs.nixlore.dev> <64103.patch.b247ffdf7667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64103#discussion_r299732341
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/pystatus.nix b/pkgs/applications/window-managers/i3/pystatus.nix
> @@ -3,19 +3,19 @@
>  python3Packages.buildPythonApplication rec {
>    # i3pystatus moved to rolling release:
>    # https://github.com/enkore/i3pystatus/issues/584
> -  version = "unstable-2019-02-10";
> +  version = "unstable-2019-06-10";
>    pname = "i3pystatus";
>    disabled = !python3Packages.isPy3k;

this will always resolve to `disabled = false`, i would just remove it.
```suggestion
```
