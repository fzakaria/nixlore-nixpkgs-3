From: "mankyKitty" <mankyKitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions: Script to generate Nix for "latest" version of all installed vscode extensions
Date: Sat, 04 Aug 2018 04:32:09 +0000
Message-ID: <44292.rc207699613@nixpkgs.nixlore.dev>
In-Reply-To: <44292.rc207698081@nixpkgs.nixlore.dev>
References: <44292@nixpkgs.nixlore.dev> <44292.rc207698081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44292#discussion_r207699613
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

I'm not sure about that, this is meant as just a helpful tool so I can see that just stubbing in a "unknown_version" in that field and reporting might be nice. But it doesn't feel like the 'nix way' to me. 

This might be used in an automated fashion, I'd rather it fail and let the human know than either introduce unexpected behaviour with defaulted string values, or even worse silently uninstalling packages (unlikely, but I worry).

Although I could make that behaviour optional... I'll have a go.
