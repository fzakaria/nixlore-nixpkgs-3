From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] feat: add cinnamon
Date: Sat, 07 Dec 2019 10:08:55 +0000
Message-ID: <74242.rc355113263@nixpkgs.nixlore.dev>
In-Reply-To: <74242.rc353467411@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev> <74242.rc353467411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242#discussion_r355113263
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
> @@ -0,0 +1,79 @@
> [...]
> +        bgSupport = true;
> +        start = ''
> +          ${pkgs.runtimeShell} ${pkgs.cinnamon.cinnamon-common}/bin/cinnamon-session-cinnamon2d &
> +          waitPID=$!
> +        '';
> +      }
> +    ];
> +  };

Yes, they just reference a wrong path
```
Exec=cinnamon-session-cinnamon2d
TryExec=/usr/bin/cinnamon2d
```
