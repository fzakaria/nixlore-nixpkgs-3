From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions: Script to generate Nix for "latest" version of all installed vscode extensions
Date: Fri, 03 Aug 2018 06:24:49 +0000
Message-ID: <44292.rc207450976@nixpkgs.nixlore.dev>
In-Reply-To: <44292.patch.9321785bab48@nixpkgs.nixlore.dev>
References: <44292@nixpkgs.nixlore.dev> <44292.patch.9321785bab48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44292#discussion_r207450976
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/update_installed_exts.sh b/pkgs/misc/vscode-extensions/update_installed_exts.sh
> @@ -0,0 +1,65 @@
> [...]
> +
> +    if [[ $RES != 404* ]]; then
> +        echo $RES
> +    fi
> +}
> +
> +function get_ver() {
> +    fetch "https://raw.githubusercontent.com/$1/$2/master/package.json" | jq '.version' | tr -d '"'

`jq '.version' | tr -d '"'` -> `jq -r .version`
