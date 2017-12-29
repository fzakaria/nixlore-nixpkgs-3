From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vcvrack: init at 0.5.1
Date: Fri, 29 Dec 2017 04:03:27 +0000
Message-ID: <33132.rc159023484@nixpkgs.nixlore.dev>
In-Reply-To: <33132.patch.7794ef2dba64@nixpkgs.nixlore.dev>
References: <33132@nixpkgs.nixlore.dev> <33132.patch.7794ef2dba64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33132#discussion_r159023484
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/vcvrack/default.nix b/pkgs/applications/audio/vcvrack/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +    # otherwise we will not find the fonts and pulgins
> +    sed src/asset.cpp -i -e "46s@.*@dir = \"$out/share\"\;@"
> +    sed src/asset.cpp -i -e "49s@.*@dir = \"$out/share\"\;@"
> +  '';
> +
> +
> +  buildPhase = ''
> +    make allplugins && make

Use `makeFlags` instead of overriding `buildPhase`. In this case it would be:

```
makeFlags = [ "allplugins" "all" ];
```

where `all` is the name of the first target in Makefile, which is probably `all`.
