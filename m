From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions: Script to generate Nix for "latest" version of all installed vscode extensions
Date: Wed, 01 Aug 2018 06:33:55 +0000
Message-ID: <44292.rc206767737@nixpkgs.nixlore.dev>
In-Reply-To: <44292.patch.9321785bab48@nixpkgs.nixlore.dev>
References: <44292@nixpkgs.nixlore.dev> <44292.patch.9321785bab48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44292#discussion_r206767737
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/update_installed_exts.sh b/pkgs/misc/vscode-extensions/update_installed_exts.sh
> @@ -0,0 +1,38 @@
> [...]
> +CODE=$1
> +
> +if [ -z "$CODE" ]; then
> +  CODE=$(pwd)/result/bin/code
> +fi
> +
> +function get_ver() {
> +  curl --silent "https://raw.githubusercontent.com/$1/$2/master/package.json" | grep '"version":' | tr -d '[:alpha:]", :'

jq might be more robust here, since `version` can be split over two lines.
