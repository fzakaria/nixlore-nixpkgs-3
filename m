From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] castor: init at 0.8.14
Date: Wed, 17 Jun 2020 22:01:26 +0000
Message-ID: <85442.rc441858675@nixpkgs.nixlore.dev>
In-Reply-To: <85442.patch.5a211182fd89@nixpkgs.nixlore.dev>
References: <85442@nixpkgs.nixlore.dev> <85442.patch.5a211182fd89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85442#discussion_r441858675
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/castor/default.nix b/pkgs/applications/networking/browsers/castor/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    gtk3
> +    gdk-pixbuf
> +    pango
> +    atk
> +    cairo
> +  ];
> +
> +  postInstall = "make PREFIX=$out copy-data";

```suggestion
  makeFlags = [
    "PREFIX=${placeholder "out"}"
  ];
  
  installTargets = [
    "install"
    "copy-data"
  ];
```
