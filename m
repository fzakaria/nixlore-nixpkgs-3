From: "mankyKitty" <mankyKitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions: Script to generate Nix for "latest" version of all installed vscode extensions
Date: Sat, 04 Aug 2018 03:23:21 +0000
Message-ID: <44292.rc207698500@nixpkgs.nixlore.dev>
In-Reply-To: <44292.rc207698081@nixpkgs.nixlore.dev>
References: <44292@nixpkgs.nixlore.dev> <44292.rc207698081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44292#discussion_r207698500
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

I spent some time trying to do exactly that and I haven't been able to manage it. I couldn't find an API for interrogating the package information either. The thing I haven't pursued is pulling apart the package once it's been downloaded. Mainly because that felt like tugging on the thread of creating proper derivations for extensions, which I haven't felt up to just yet.

Sorry this is sort of turning into a bit of an epic PR for something so unremarkable, I do appreciate all the help and patience. 👍
