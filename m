From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions: Script to generate Nix for "latest" version of all installed vscode extensions
Date: Sun, 05 Aug 2018 03:29:38 +0000
Message-ID: <44292.rc207724456@nixpkgs.nixlore.dev>
In-Reply-To: <44292.patch.9321785bab48@nixpkgs.nixlore.dev>
References: <44292@nixpkgs.nixlore.dev> <44292.patch.9321785bab48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44292#discussion_r207724456
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/update_installed_exts.sh b/pkgs/misc/vscode-extensions/update_installed_exts.sh
> @@ -1,52 +1,42 @@
> [...]
> 
> -    SHA=$(curl --silent $URL | sha256sum | awk '{ print $1 }')
> +    # Quietly but delicately curl down the file, blowing up at the first sign of trouble.
> +    curl --silent --show-error --fail -X GET -o "$EXTTMP/$N.zip" "$URL"
> +    # Unpack the file we need (no need to unpack everything)
> +    unzip -qd "$EXTTMP/$N" "$EXTTMP/$N.zip" "extension/package.json"
> +    # Pull out the version
> +    VER=$(jq -r '.version' < "$EXTTMP/$N/extension/package.json")

:fireworks: Yay!
