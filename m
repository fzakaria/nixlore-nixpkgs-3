From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.backports_shutil_get_terminal_size: 1.0 -> 2018-06-30
Date: Sun, 01 Jul 2018 22:58:29 +0000
Message-ID: <42840.rc199364398@nixpkgs.nixlore.dev>
In-Reply-To: <42840.rc199363907@nixpkgs.nixlore.dev>
References: <42840@nixpkgs.nixlore.dev> <42840.rc199363907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42840#discussion_r199364398
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/backports_shutil_get_terminal_size/default.nix b/pkgs/development/python-modules/backports_shutil_get_terminal_size/default.nix
> @@ -1,17 +1,25 @@
> [...]
> +  # terminal size 0. See https://trac.sagemath.org/ticket/25320#comment:5.
> +  # Unfortunately the maintainer seems inactive and has not responded to
> +  # a request for a new release since 2016:
> +  # https://github.com/chrippa/backports.shutil_get_terminal_size/issues/7
> +  src = fetchFromGitHub {
> +    owner = "chrippa";
> +    repo = "backports.shutil_get_terminal_size";
> +    rev = "159e269450dbf37c3a837f6ea7e628d59acbb96a";

I thought it was supposed to be the date of inclusion of nixpkgs. Doesn't matter either way, I'll change it.
