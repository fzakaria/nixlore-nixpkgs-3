From: "SomeDer" <SomeDer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] colorls: init at 1.1.1
Date: Thu, 28 Mar 2019 22:11:16 +0000
Message-ID: <58289.rc270218463@nixpkgs.nixlore.dev>
In-Reply-To: <58289.rc270015817@nixpkgs.nixlore.dev>
References: <58289@nixpkgs.nixlore.dev> <58289.rc270015817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58289#discussion_r270218463
X-GitHub-Login: SomeDer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/colorls/default.nix b/pkgs/tools/misc/colorls/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  name = "${gemName}-${version}";
> +  source.sha256 = "ac553738fc05778a6683cd66ca533a879e521f8a3673e3fa2c0c9b5c40572194";
> +  buildInputs = [ clocale filesize manpages rainbow ];
> +  postInstall = ''
> +    mkdir -p $out/share/fonts
> +    cp ${nerdFont} "$out/share/fonts/"
> +    printf '\033[0;31m' # red
> +    echo "You may need to run fc-cache -r and/or open a new terminal for fonts to work"

It worked for me on NixOS:
```
$ fc-cache -rv
/home/me/.nix-profile/share/fonts: caching, new cache contents: 1 fonts, 0 dirs
/nix/var/nix/profiles/default/share/fonts: caching, new cache contents: 1 fonts, 0 dirs
```
I feel that it would be more convenient to include the fonts, especially since this doesn't require all of nerdfonts (which takes very long to install).

However, I have applied your suggestions.
