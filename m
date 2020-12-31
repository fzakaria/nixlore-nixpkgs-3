From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] resholve: init at 0.4.0
Date: Thu, 31 Dec 2020 02:29:42 +0000
Message-ID: <85827.rc550379471@nixpkgs.nixlore.dev>
In-Reply-To: <85827.rc550364088@nixpkgs.nixlore.dev>
References: <85827@nixpkgs.nixlore.dev> <85827.rc550364088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85827#discussion_r550379471
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/deps.nix b/pkgs/development/misc/resholve/deps.nix
> @@ -0,0 +1,150 @@
> [...]
> +      fetchSubmodules = true;
> +    };
> +    # just for submodule IIRC
> +    nativeBuildInputs = [ git ];
> +  };
> +
> +  # resholve's primary dependency is this developer build of the oil shell.
> +  oildev = python27.pkgs.buildPythonPackage rec {

You could, for example, open a PR with only `oildshell`, `oildev` and maybe `py-yajl`, making it easier to review only those dependencies. Afterwards you could make this PR depends on those dependencies.
