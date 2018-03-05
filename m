From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linkchecker: 9.3 -> 9.3.1
Date: Mon, 05 Mar 2018 14:45:12 +0000
Message-ID: <36228.rc172208806@nixpkgs.nixlore.dev>
In-Reply-To: <36228.patch.93752a8eebfe@nixpkgs.nixlore.dev>
References: <36228@nixpkgs.nixlore.dev> <36228.patch.93752a8eebfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36228#discussion_r172208806
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/linkchecker/default.nix b/pkgs/tools/networking/linkchecker/default.nix
> @@ -1,22 +1,49 @@
> [...]
> +      });
> +    };
> +  }).pkgs;
> +in
>  python2Packages.buildPythonApplication rec {
> -  name = "LinkChecker-${version}";
> -  version = "9.3";
> +  pname = "LinkChecker-${version}";

`pname` should not include the version. `name` will be set to `"${pname}-${version}"` automatically
