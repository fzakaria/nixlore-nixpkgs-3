From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] redshift: drop and rename service to gammastep
Date: Mon, 05 Oct 2026 18:42:53 +0000
Message-ID: <569651.rc4187506201@nixpkgs.nixlore.dev>
In-Reply-To: <569651.patch.9b8d59155ccd@nixpkgs.nixlore.dev>
References: <569651@nixpkgs.nixlore.dev> <569651.patch.9b8d59155ccd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569651#discussion_r4187506201
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261005184253.Yt2vTvHxxNyL8mQVEPOvpsY9dU56-vDPhb6bk-y5xFU@z>

> diff --git a/nixos/modules/services/desktops/gammastep.nix b/nixos/modules/services/desktops/gammastep.nix
> @@ -87,14 +105,14 @@ in
> [...]
> -      example = "/bin/redshift-gtk";
> +      default = "/bin/gammastep";
> +      example = "/bin/gammastep-indicator";
>        description = ''
> -        Redshift executable to use within the package.
> +        Gammastep executable to use within the package.
>        '';
>      };

since a) redshift is gone and b) Nixpkgs has `meta.mainProgram`, this option is no longer necessary
```suggestion
```

and also replace the systemd service command with `lib.getExe cfg.package` at line 156 (i can't attach a comment there)
