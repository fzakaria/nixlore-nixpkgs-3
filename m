From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fava: 1.10 -> 1.11
Date: Fri, 06 Sep 2019 11:09:02 +0000
Message-ID: <68165.rc321686219@nixpkgs.nixlore.dev>
In-Reply-To: <68165.patch.5e8b2668e721@nixpkgs.nixlore.dev>
References: <68165@nixpkgs.nixlore.dev> <68165.patch.5e8b2668e721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68165#discussion_r321686219
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/fava/default.nix b/pkgs/applications/office/fava/default.nix
> @@ -28,6 +27,11 @@ buildPythonApplication rec {
>        simplejson
>      ];
>  
> +  # CLI test expects fava on $PATH.  Not sure why static_url fails.
> +  checkPhase = ''
> +    py.test tests -k 'not cli and not static_url'

Fava seems to serve its static content (application data) with `mtime` in the query parameter. This is derived from the modification time of these files. Nix sets these times to `1970-01-01 01:00:01.000000000 +0100` to reduce entropy in the store. Hence, fava will serve static file urls with a broken cache busting parameter.

This feature should be patched to use the store hash instead of mtime for cache busting.

[`static_url` definition](https://github.com/beancount/fava/blob/433137d948fddf8f818311b602fd895a737bf897/fava/application.py#L144)

The cli test can be skipped if you can manually confirm that the cli starts.
