From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gnome-terminal: init
Date: Wed, 21 Aug 2019 20:05:57 +0000
Message-ID: <66990.rc316377872@nixpkgs.nixlore.dev>
In-Reply-To: <66990.patch.79dd78b911e9@nixpkgs.nixlore.dev>
References: <66990@nixpkgs.nixlore.dev> <66990.patch.79dd78b911e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66990#discussion_r316377872
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/vte.nix b/nixos/modules/config/vte.nix
> @@ -0,0 +1,52 @@
> [...]
> +with lib;
> +
> +let
> +
> +  vteInitSnippet = ''
> +    # Show current working directory in VTE terminals window title.
> +    # Supports both bash and zsh, requires interactive shell.
> +    . ${pkgs.gnome3.vte}/etc/profile.d/vte.sh

drop alias

```suggestion
    . ${pkgs.vte}/etc/profile.d/vte.sh
```
