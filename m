From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cypress: init at 3.4.0
Date: Tue, 16 Jul 2019 19:58:19 +0000
Message-ID: <64907.rc304092648@nixpkgs.nixlore.dev>
In-Reply-To: <64907.patch.db599c86c5fa@nixpkgs.nixlore.dev>
References: <64907@nixpkgs.nixlore.dev> <64907.patch.db599c86c5fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64907#discussion_r304092648
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/cypress/default.nix b/pkgs/development/web/cypress/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  dontPatchELF = true;
> +
> +  nativeBuildInputs = [ autoPatchelfHook ];
> +
> +  buildInputs = with xorg; [
> +    libXScrnSaver libXdamage libXtst
> +  ] ++ [
> +    nss gtk2 alsaLib gnome2.GConf gnome3.gtk unzip

```suggestion
    nss gtk2 alsaLib gnome2.GConf gtk3 unzip
```

No aliases
