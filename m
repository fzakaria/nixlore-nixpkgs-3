From: "cdyson37" <cdyson37@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pydot_ng: fix graphviz path and tests (fixes #64461)
Date: Tue, 09 Jul 2019 05:28:12 +0000
Message-ID: <64462.rc301401337@nixpkgs.nixlore.dev>
In-Reply-To: <64462.rc301351049@nixpkgs.nixlore.dev>
References: <64462@nixpkgs.nixlore.dev> <64462.rc301351049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64462#discussion_r301401337
X-GitHub-Login: cdyson37
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydot_ng/default.nix b/pkgs/development/python-modules/pydot_ng/default.nix
> @@ -16,13 +17,17 @@ buildPythonPackage rec {
> [...]
>    };
>  
> -  buildInputs = [ pytest unittest2 ];
> +  patches = [ ./0001-graphviz_path.patch ];
> +
> +  postPatch =
> +    ''
> +    sed -i 's#NIX_GRAPHVIZ_PATH#"${pkgs.graphviz}/bin"#g' pydot_ng/__init__.py;

If we just modify the `PATH` then the tests will pass, but surely at module import time there's no guarantee that `dot` will be found (or that it's the same `dot` we ran the tests against). Apologies if that's what you're already saying, I'm a little confused by your comment.

I agree depending on the exact text is a bit ugly.
