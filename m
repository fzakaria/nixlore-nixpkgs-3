From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions: Script to generate Nix for "latest" version of all installed vscode extensions
Date: Mon, 06 Aug 2018 23:35:59 +0000
Message-ID: <44292.rc208059377@nixpkgs.nixlore.dev>
In-Reply-To: <44292.patch.9321785bab48@nixpkgs.nixlore.dev>
References: <44292@nixpkgs.nixlore.dev> <44292.patch.9321785bab48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44292#discussion_r208059377
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/update_installed_exts.sh b/pkgs/misc/vscode-extensions/update_installed_exts.sh
> @@ -0,0 +1,67 @@
> [...]
> +# Begin the printing of the nix expression that will house the list of extensions.
> +printf '{ extensions = [\n'
> +
> +# Note that we are only looking to update extensions that are already installed.
> +for i in $($CODE --list-extensions)
> +do
> +    OWNER=$(echo "$i" | awk -F '.' '{ print $1 }';)
> +    EXT=$(echo "$i" | awk -F '.' '{ print $2 }';)

You can just use `cut -d. -f1` and `-f2` for this. Then awk also won't be a dependency anymore (it's currently not declared in the nix-shellbang even).
