From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] WIP: EDK2, OVMF.fd: fixes for cross-compilation + dependencies + armv7l
Date: Sun, 30 Dec 2018 06:04:39 +0000
Message-ID: <53064.rc244524791@nixpkgs.nixlore.dev>
In-Reply-To: <53064.patch.e70532c32801@nixpkgs.nixlore.dev>
References: <53064@nixpkgs.nixlore.dev> <53064.patch.e70532c32801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53064#discussion_r244524791
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/edk2/default.nix b/pkgs/development/compilers/edk2/default.nix
> @@ -1,16 +1,25 @@
> [...]
> +  else
> +    throw "Unsupported architecture" 
> +;
> +
> +buildPythonEnv = buildPackages.python2.withPackages(ps: [ps.tkinter]);
> +pythonEnv = python2.withPackages(ps: [ps.tkinter]);
> +
> +targetArch = envToArch stdenv;

this should use build/host/targetPlatform not stdenv
