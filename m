From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pop-gtk-theme: init at 2019-11-13
Date: Thu, 12 Dec 2019 10:27:48 +0000
Message-ID: <75494.rc357068205@nixpkgs.nixlore.dev>
In-Reply-To: <75494.patch.79850f5df836@nixpkgs.nixlore.dev>
References: <75494@nixpkgs.nixlore.dev> <75494.patch.79850f5df836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75494#discussion_r357068205
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/pop-gtk/default.nix b/pkgs/data/themes/pop-gtk/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  propagatedUserEnvPkgs = [
> +    gtk-engine-murrine
> +  ];
> +
> +  postPatch = ''
> +    for file in $(find -name render-\*.sh); do
> +      patchShebangs $file

```suggestion
      patchShebangs "$file"
```

rather important in this case :smile:
