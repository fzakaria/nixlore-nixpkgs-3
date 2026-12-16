From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/geoclue2: RFC 42 compliance
Date: Wed, 16 Dec 2026 15:40:09 +0000
Message-ID: <548689.rc4948617483@nixpkgs.nixlore.dev>
In-Reply-To: <548689.patch.5d430012ea91@nixpkgs.nixlore.dev>
References: <548689@nixpkgs.nixlore.dev> <548689.patch.5d430012ea91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548689#discussion_r4948617483
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
> @@ -7,242 +7,341 @@
> [...]
> +                "geoclue-demo-agent"
> +              ];
> +              defaultText = lib.literalExpression ''
> +                [
> +                  "gnome-shell"
> +                  "io.elementary.desktop.agent-geoclue2"
> +                ]
> +                ++ lib.optionals config.geoclue2.demoAgent.enable [

```suggestion
                ++ lib.optionals config.services.geoclue2.demoAgent.enable [
```
