From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: add update script to update srcDeps from WORKSPACE file
Date: Thu, 13 Jun 2019 18:35:50 +0000
Message-ID: <63077.rc293521580@nixpkgs.nixlore.dev>
In-Reply-To: <63077.patch.62bbfa914b09@nixpkgs.nixlore.dev>
References: <63077@nixpkgs.nixlore.dev> <63077.patch.62bbfa914b09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63077#discussion_r293521580
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/update-srcDeps.py b/pkgs/development/tools/build-managers/bazel/update-srcDeps.py
> @@ -0,0 +1,52 @@
> [...]
> +def node_repositories(**kw): pass
> +def sass_repositories(**kw): pass
> +def register_execution_platforms(*args): pass
> +
> +# execute the WORKSPACE like it was python code in this module,
> +# using all the function stubs from above.
> +with open(sys.argv[1]) as f:
> +    exec(f.read())

Clever! :tophat:
