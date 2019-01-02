From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] WIP: EDK2, OVMF.fd: fixes for cross-compilation + dependencies + armv7l
Date: Wed, 02 Jan 2019 05:49:10 +0000
Message-ID: <53064.rc244665473@nixpkgs.nixlore.dev>
In-Reply-To: <53064.patch.e70532c32801@nixpkgs.nixlore.dev>
References: <53064@nixpkgs.nixlore.dev> <53064.patch.e70532c32801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53064#discussion_r244665473
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/edk2/default.nix b/pkgs/development/compilers/edk2/default.nix
> @@ -1,16 +1,25 @@
> [...]
> +    throw "Unsupported architecture" 
> +;
> +
> +buildPythonEnv = buildPackages.python2.withPackages(ps: [ps.tkinter]);
> +pythonEnv = python2.withPackages(ps: [ps.tkinter]);
> +
> +targetArch = envToArch targetPlatform;
> +hostArch = envToArch buildPlatform;

Should be `hostPlatform`. It's not a good idea to get tricky and rename these!
