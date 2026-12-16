From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-lumo-code: init at 0.6.9
Date: Wed, 16 Dec 2026 15:16:11 +0000
Message-ID: <600453.rc4948222745@nixpkgs.nixlore.dev>
In-Reply-To: <600453.rc4882635506@nixpkgs.nixlore.dev>
References: <600453@nixpkgs.nixlore.dev> <600453.rc4882635506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600453#discussion_r4948222745
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216151611.MrCbdQtJJW-8pa3o4veJPJexnbGJSLv3DGJ5ywouGYI@z>

> diff --git a/pkgs/by-name/pr/proton-lumo-code/package.nix b/pkgs/by-name/pr/proton-lumo-code/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +        };
> +    updateScript = ./update.sh;
> +  };
> +
> +  meta = {
> +    description = "Terminal coding agent built on Lumo, Proton's AI assistant";
> +    homepage = "https://proton.me/lumo/code";
> +    license = lib.licenses.gpl3Plus;

I've [just asked in Matrix](https://matrix.to/#/!6oudZq5zJjAyrxL2uY:0upti.me/$qZIFQVdhB1dOGSHD-RSrQ5b87-Jse4S3fvVRsB4F2Tg?via=laas.fr&via=matrix.org&via=node.marinchik.ink), and `@K900` mentioned this:

> The “Corresponding Source” for a work in object code form means all the source code needed to generate, install, and (for an executable work) run the object code and to modify the work, including scripts to control those activities.
> https://github.com/ProtonLumo/lumo-code/blob/ad85b8c867f985b957845558e43a86e49087967b/LICENSE#L134

(Or at least this is my interpretation of his irony)

So it looks like they violate their own license...

I did not receive a straight answer to my question, so let's play it safe and set it to `unfree`:
```suggestion
    # some of the dependencies are unfree, so that means we install unfree code on the user's system?
    # https://github.com/ProtonLumo/lumo-code/blob/ad85b8c867f985b957845558e43a86e49087967b/README.md#building-from-source
    license = lib.licenses.unfree;
```
