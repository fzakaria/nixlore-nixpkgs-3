From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] huginn: init at 2016-09-14
Date: Mon, 10 Oct 2016 22:39:14 +0000
Message-ID: <18590.rc82696166@nixpkgs.nixlore.dev>
In-Reply-To: <18590.patch.5c5c952f7fd9@nixpkgs.nixlore.dev>
References: <18590@nixpkgs.nixlore.dev> <18590.patch.5c5c952f7fd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18590#discussion_r82696166
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/huginn.nix b/nixos/modules/services/misc/huginn.nix
> @@ -0,0 +1,728 @@
> [...]
> +    DATABASE_POOL= (toString cfg.databasePool);
> +    DATABASE_USERNAME=cfg.databaseUser;
> +    DATABASE_PASSWORD=cfg.databasePassword;
> +    # Optionally set an asset host
> +    ASSET_HOST=cfg.assetHost;
> +    FORCE_SSL= (if cfg.forceSSL then "true" else "false");
> +    INVITATION_CODE=cfg.registration.invitationCode;
> +    SKIP_INVITATION_CODE=(if cfg.registration.skipInvitation then "true" else "false");

maybe replace by a helper function:

```
toBool = option : if option then "true" else "false";
...
SKIP_INVITATION_CODE=(toBool cfg.registration.skipInvitation);
```
