From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird: rewrite (68.2.2 -> 68.3.0)
Date: Mon, 09 Dec 2019 06:04:00 +0000
Message-ID: <75328.c563078048@nixpkgs.nixlore.dev>
In-Reply-To: <75328@nixpkgs.nixlore.dev>
References: <75328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75328#issuecomment-563078048
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @worldofpeace Done, I left the arrays as-is because I don't like the 1/line look, if I must I will change it.
> 
> I simplified the `makeDesktopItem` and `patchelf` stuff, I'd like a suggestion on how to lift the default-toolkit selection off of the script portion, it looks dirty and it's hard to read.
> 
> I mean the
> 
> ```nix
>     "--enable-default-toolkit=cairo-gtk${if gtk3Support then "3${lib.optionalString waylandSupport "-wayland"}" else "2"}"
> ```
> 
> line.

You could put it in `let in`
```
let 
  toolkitSlug = if gtk3Support then ''
    3${optionalString waylandSupport "-wayland"}
  '' else "2";

  toolkitValue = "cairo-gtk${toolkitSlug}"
in
```

This also reminds me that `waylandSupport` logically implicates `gtk3Support`.
