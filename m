From: "gnprice" <gnprice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.jupyter_core: fix search path
Date: Thu, 02 Apr 2020 06:47:19 +0000
Message-ID: <83619.rc402086089@nixpkgs.nixlore.dev>
In-Reply-To: <83619.patch.6ae6ec5f6247@nixpkgs.nixlore.dev>
References: <83619@nixpkgs.nixlore.dev> <83619.patch.6ae6ec5f6247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83619#discussion_r402086089
X-GitHub-Login: gnprice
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

I'm a bit confused here; perhaps you can fill in something I'm missing.

In a comment, you say that when you run into the issue this is meant to fix:
> `sys.argv[0]` is pointing to the raw python interpreter instead of the wrapper.

But `sys.executable` is itself meant to be the path to the Python interpreter. (That's its documented meaning upstream, at least.)

What path is `sys.executable` pointing to in the situation where you're seeing the issue, and how does it relate to the path pointed to by `sys.argv[0]`?
