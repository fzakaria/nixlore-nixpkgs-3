From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions: Script to generate Nix for "latest" version of all installed vscode extensions
Date: Fri, 03 Aug 2018 07:48:32 +0000
Message-ID: <44292.rc207466374@nixpkgs.nixlore.dev>
In-Reply-To: <44292.patch.9321785bab48@nixpkgs.nixlore.dev>
References: <44292@nixpkgs.nixlore.dev> <44292.patch.9321785bab48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44292#discussion_r207466374
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/update_installed_exts.sh b/pkgs/misc/vscode-extensions/update_installed_exts.sh
> @@ -0,0 +1,65 @@
> [...]
> +
> +function fail() {
> +    echo $1 >&2
> +    exit 1
> +}
> +
> +function fetch() {
> +    RES=$(curl --silent "$1")

`--silent --show-error --fail` and fail on error is better then checking for `404` because it also catch other server errors (500) and network failure.
