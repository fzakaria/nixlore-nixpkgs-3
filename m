From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gtk: init
Date: Sun, 08 Mar 2020 09:06:49 +0000
Message-ID: <80865.rc389349980@nixpkgs.nixlore.dev>
In-Reply-To: <80865.rc382974199@nixpkgs.nixlore.dev>
References: <80865@nixpkgs.nixlore.dev> <80865.rc382974199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80865#discussion_r389349980
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/gtk/gtk.nix b/nixos/modules/config/gtk/gtk.nix
> @@ -0,0 +1,160 @@
> [...]
> +        type = types.str;
> +      };
> +    };
> +  };
> +  themeType = types.submodule {
> +    options = {
> +      package = mkOption {
> +        internal = true;

@Infinisil the package for option may be already provided in other place, for e.g. in `qt` module or it maybe a common font. There is no reason to force user set package for every option here.
