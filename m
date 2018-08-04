From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions: Script to generate Nix for "latest" version of all installed vscode extensions
Date: Sat, 04 Aug 2018 03:46:48 +0000
Message-ID: <44292.rc207698925@nixpkgs.nixlore.dev>
In-Reply-To: <44292.rc207698081@nixpkgs.nixlore.dev>
References: <44292@nixpkgs.nixlore.dev> <44292.rc207698081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44292#discussion_r207698925
X-GitHub-Login: worldofpeace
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

We get some really good code reviews in here at nixpkgs. :smile: 

In the event that the extensions version can't be found it would be nice if it didn't fail and continued on to the next extension. Maybe just leave that particular expression incomplete (missing the version) and then print at the end what extension/s a version couldn't be found?
