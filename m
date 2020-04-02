From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.jupyter_core: fix search path
Date: Thu, 02 Apr 2020 19:25:36 +0000
Message-ID: <83619.rc402557731@nixpkgs.nixlore.dev>
In-Reply-To: <83619.rc402086089@nixpkgs.nixlore.dev>
References: <83619@nixpkgs.nixlore.dev> <83619.rc402086089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83619#discussion_r402557731
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyter_core/fix-search-path.patch b/pkgs/development/python-modules/jupyter_core/fix-search-path.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/jupyter_core/command.py
> ++++ b/jupyter_core/command.py
> +@@ -166,7 +166,7 @@ def _path_with_self():
> +     else:
> +         path_list.append(bindir)
> + 
> +-    scripts = [sys.argv[0]]
> ++    scripts = [sys.argv[0],sys.executable]

I'm not too sure on how the those are actually evaluated, but `sys.argv[0]` doesn't point to `sys.executable` since I had to make this in the first place.

The actual python script in the `python-env` is a wrapper that calls the python interpreter, so that's probably why `sys.argv[0]` evaluates to the interpreter while `sys.executable` refers to the script that started it.

I'll be able to get some output to illustrate this tomorrow.
