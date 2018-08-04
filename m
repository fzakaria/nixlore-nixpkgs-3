From: "mankyKitty" <mankyKitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions: Script to generate Nix for "latest" version of all installed vscode extensions
Date: Sat, 04 Aug 2018 04:46:49 +0000
Message-ID: <44292.rc207699837@nixpkgs.nixlore.dev>
In-Reply-To: <44292.rc207698081@nixpkgs.nixlore.dev>
References: <44292@nixpkgs.nixlore.dev> <44292.rc207698081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44292#discussion_r207699837
X-GitHub-Login: mankyKitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/update_installed_exts.sh b/pkgs/misc/vscode-extensions/update_installed_exts.sh
> @@ -2,23 +2,41 @@
> [...]
> +        echo ""
> +    else
> +        # boo!
> +        fail "Received $STATUS response when requesting package.json for $1.$2"
> +    fi
>  }
>  
> +# Try to fetch the SHA256 of the extension bundle via the VisualStudio Marketplace "API".

I can more reliably get the version with a single request now, I'll tidy this up a bit more!
