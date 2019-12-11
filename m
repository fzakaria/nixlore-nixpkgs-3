From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pop-gtk-theme: init at 2019-11-13
Date: Wed, 11 Dec 2019 13:48:31 +0000
Message-ID: <75494.rc356607260@nixpkgs.nixlore.dev>
In-Reply-To: <75494.patch.79850f5df836@nixpkgs.nixlore.dev>
References: <75494@nixpkgs.nixlore.dev> <75494.patch.79850f5df836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75494#discussion_r356607260
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/pop-gtk/default.nix b/pkgs/data/themes/pop-gtk/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +      --replace '/usr/bin/optipng' '${optipng}/bin/optipng'
> +  '';
> +
> +  enableParallelBuilding = true;
> +
> +  meta = with stdenv.lib; {
> +    description = "System76 Pop GTK+ Theme";
> +    homepage    = https://github.com/pop-os/gtk-theme;

```suggestion
    homepage    = "https://github.com/pop-os/gtk-theme";
```

We had a [recent decision](https://github.com/NixOS/rfcs/pull/45) to favor quoting URLs. It's not yet generalized in nixpkgs but since this is an init of a new pkg, let's do it right from the start. :)
