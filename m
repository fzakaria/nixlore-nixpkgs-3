From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] sage: make sage usable as a python library
Date: Sun, 24 Mar 2019 22:46:44 +0000
Message-ID: <58230.rc268457352@nixpkgs.nixlore.dev>
In-Reply-To: <58230.patch.63b2eebec002@nixpkgs.nixlore.dev>
References: <58230@nixpkgs.nixlore.dev> <58230.patch.63b2eebec002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58230#discussion_r268457352
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/sage/wrap.nix b/pkgs/applications/science/math/sage/wrap.nix
> @@ -0,0 +1,48 @@
> [...]
> +  scriptToExecute = "import os\n" + lib.concatStringsSep "\n" (generateWrapperLines { inherit set prefix; }) + "\n" + code;
> +  targetDir = "${placeholder "out"}/lib/${python.libPrefix}/site-packages/${module_name}/";
> +  wrapperScript = ''
> +    import sys
> +    exec(compile(open('${targetDir}/inject.py').read(), '${targetDir}/inject.py', 'exec'), {}, {})
> +    sys.path = [ '${packageToWrap}/lib/${python.libPrefix}/site-packages' ] + sys.path
> +    sys.modules.pop(__name__)
> +    import ${module_name}

@FRidh @dotlambda what do you think about this?

It turns out we actually *can* wrap python libraries (continuing the discussion in https://github.com/NixOS/nixpkgs/pull/53816). The trick is to create a module with the same name that does whatever the wrapper is supposed to do and then swaps itself out with the actual module (like `exec` in bash).

Here I use this for sage, but it could be generalized and used for gnome etc. where we need to set certain environment variables.

There is a usage example in `sage-env.nix` (better look at the file directly instead of the diff).
