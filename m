From: "mankyKitty" <mankyKitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions: Script to generate Nix for "latest" version of all installed vscode extensions
Date: Mon, 06 Aug 2018 23:51:21 +0000
Message-ID: <44292.rc208061527@nixpkgs.nixlore.dev>
In-Reply-To: <44292.rc208060885@nixpkgs.nixlore.dev>
References: <44292@nixpkgs.nixlore.dev> <44292.rc208060885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44292#discussion_r208061527
X-GitHub-Login: mankyKitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/update_installed_exts.sh b/pkgs/misc/vscode-extensions/update_installed_exts.sh
> @@ -0,0 +1,67 @@
> [...]
> +    # Calculate the SHA
> +    SHA=$(nix-hash --flat --base32 --type sha256 "$EXTTMP/$N.zip")
> +
> +    # Clean up.
> +    rm -Rf "$EXTTMP"
> +    # I don't like 'rm -Rf' lurking in my scripts but this seems appropriate
> +
> +    printf "  {\n    name = \"%s\";\n    publisher = \"%s\";\n    version = \"%s\";\n    sha256 = \"%s\";\n  }\n" "$2" "$1" "$VER" "$SHA"

Thanks for that, i was trying to bang something like that into shape but couldn't make it stick. Ta. :)
