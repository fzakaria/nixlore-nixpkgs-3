From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/spacecookie: init
Date: Sun, 08 Dec 2019 18:56:04 +0000
Message-ID: <75103.rc355206755@nixpkgs.nixlore.dev>
In-Reply-To: <75103.patch.25503db8e845@nixpkgs.nixlore.dev>
References: <75103@nixpkgs.nixlore.dev> <75103.patch.25503db8e845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75103#discussion_r355206755
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/spacecookie.nix b/nixos/modules/services/networking/spacecookie.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +with lib;
> +
> +let
> +  cfg = config.services.spacecookie;
> +  defaultUser = "spacecookie";
> +  configFile = pkgs.writeText "spacecookie.json" (lib.generators.toJSON {} {
> +    hostname = cfg.hostname;

```suggestion
    inherit (cfg) hostname port user root;
```
