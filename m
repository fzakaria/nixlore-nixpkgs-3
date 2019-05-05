From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Warn on deprecated /var/run in shell paths
Date: Sun, 05 May 2019 17:26:47 +0000
Message-ID: <60996.rc281031206@nixpkgs.nixlore.dev>
In-Reply-To: <60996.patch.bec04f2c66d1@nixpkgs.nixlore.dev>
References: <60996@nixpkgs.nixlore.dev> <60996.patch.bec04f2c66d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60996#discussion_r281031206
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -239,6 +239,13 @@ rec {
>        check = x: (package.check x) && (hasAttr "shellPath" x);
>      };
>  
> +    shell = either path shellPackage // {
> +      check = x: (path.check x || shellPackage.check) &&
> +        builtins.substring 0 8 (toString x) != "/var/run" || throw ''
> +          /var/run is deprecated. Please use ${builtins.substring 4 100 (toString x)} instead of ${x} for your shell.

```suggestion
          /var/run is deprecated. Please use ${removePrefix "/var" (toString x)} instead of ${x} for your shell.
```
