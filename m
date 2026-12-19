From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dux-edit: init at 2.2.1
Date: Sat, 19 Dec 2026 19:24:32 +0000
Message-ID: <604582.rc4989557141@nixpkgs.nixlore.dev>
In-Reply-To: <604582.rc4988878803@nixpkgs.nixlore.dev>
References: <604582@nixpkgs.nixlore.dev> <604582.rc4988878803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604582#discussion_r4989557141
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219192432.ca5vH3FIs1l4rhgSFdd249MQCmLoFk8d7VuIDmjOJEs@z>

> diff --git a/nixos/modules/programs/dux-edit.nix b/nixos/modules/programs/dux-edit.nix
> @@ -0,0 +1,33 @@
> [...]
> +    security.polkit = {
> +      enable = lib.mkDefault true;
> +      enablePkexecWrapper = lib.mkDefault true;
> +    };
> +  };
> +
> +  meta.teams = [ lib.teams.duxlabs ];
> +}

I have changed the module to be only for plugins now instead. The plugin implementation should almost match the `dux-shell` one with the only difference being that Dux Edit searches for plugins in `/usr/share/dux/edit/plugins` and I changed it to match the dux-shell one so that it stores them in `/etc/xdg/dux/edit/plugins` instead.
