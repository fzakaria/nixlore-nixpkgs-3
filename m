From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.harlequin-snowflake: init at 0.1.0, harlequin: add snowflake adapter
Date: Tue, 08 Dec 2026 14:36:54 +0000
Message-ID: <596192.rc4842397041@nixpkgs.nixlore.dev>
In-Reply-To: <596192.patch.9cca38900079@nixpkgs.nixlore.dev>
References: <596192@nixpkgs.nixlore.dev> <596192.patch.9cca38900079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596192#discussion_r4842397041
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208143654.2oBzv6jncnp4qGKdbfhPyAh2_S2blbRDjAyRnBbo2DU@z>

> diff --git a/pkgs/development/python-modules/harlequin-snowflake/default.nix b/pkgs/development/python-modules/harlequin-snowflake/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  pythonRemoveDeps = [
> +    "harlequin"
> +  ];
> +
> +  meta = {
> +    description = "Harlequin adapter for Snowflake";
> +    homepage = "https://github.com/tconbeer/harlequin-snowflake";
> +    changelog = "https://github.com/tconbeer/harlequin-snowflake/blob/v${finalAttrs.version}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/tconbeer/harlequin-snowflake/blob/${finalAttrs.src.rev}/CHANGELOG.md";
```
