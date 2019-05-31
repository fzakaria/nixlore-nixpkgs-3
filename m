From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pympress: init at 1.2.0
Date: Fri, 31 May 2019 19:55:09 +0000
Message-ID: <62137.rc289530737@nixpkgs.nixlore.dev>
In-Reply-To: <62137.patch.6b9a6f29b7b3@nixpkgs.nixlore.dev>
References: <62137@nixpkgs.nixlore.dev> <62137.patch.6b9a6f29b7b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62137#discussion_r289530737
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/pympress/default.nix b/pkgs/applications/office/pympress/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    wrapGAppsHook
> +  ];
> +
> +  buildInputs = with pkgs; [
> +    gtk3
> +    gobject-introspection
> +    libcanberra-gtk3
> +    (poppler.override {introspectionSupport = true;})

```suggestion
    poppler_gi
```
