From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/geoclue2: RFC 42 compliance
Date: Wed, 16 Dec 2026 20:30:33 +0000
Message-ID: <548689.rc4952756549@nixpkgs.nixlore.dev>
In-Reply-To: <548689.patch.5d430012ea91@nixpkgs.nixlore.dev>
References: <548689@nixpkgs.nixlore.dev> <548689.patch.5d430012ea91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548689#discussion_r4952756549
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
> @@ -251,6 +350,54 @@ in
> [...]
>    ###### implementation
>    config = lib.mkIf cfg.enable {
> +    assertions = [
> +      {
> +        assertion = lib.intersectAttrs cfg.settings appConfig' == { };
> +        message = "Overlap between `services.geoclue2.settings' and `services.geoclue2.appConfig'. Cannot have an application with the same desktop ID as a settings section.";
> +      }
> +    ];

```suggestion
    ]
    ++ lib.mapAttrsToList (name: app: {
      assertion = app.allowed != null && app.system != null;
      message = "`services.geoclue2.appConfig.${name}' must set both `allowed' and `system'.";
    }) appConfig';
```

These fields are suppose to be `types.bool`, and they are on master. This PR wraps them with `nullOr` for backwards compatibility, to fall back to their old attributes:
```nix
        allowed = if x.allowed != null then x.allowed else x.isAllowed or null;
        system = if x.system != null then x.system else x.isSystem or null;
```
The final value could stay null, which would then leak into the config. The assertion makes that an evaluation error, like on master.
