From: "mankyKitty" <mankyKitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions: Script to generate Nix for "latest" version of all installed vscode extensions
Date: Sat, 04 Aug 2018 01:59:17 +0000
Message-ID: <44292.rc207696761@nixpkgs.nixlore.dev>
In-Reply-To: <44292.rc207466374@nixpkgs.nixlore.dev>
References: <44292@nixpkgs.nixlore.dev> <44292.rc207466374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44292#discussion_r207696761
X-GitHub-Login: mankyKitty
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

I've removed that function and reworked `get_ver` to be more adept at handling errors.
