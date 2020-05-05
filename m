From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd: move systemd-provided NSS modules to systemd module
Date: Tue, 05 May 2020 13:47:41 +0000
Message-ID: <86940.rc420122309@nixpkgs.nixlore.dev>
In-Reply-To: <86940.patch.c0995d22eed1@nixpkgs.nixlore.dev>
References: <86940@nixpkgs.nixlore.dev> <86940.patch.c0995d22eed1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86940#discussion_r420122309
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -827,6 +827,27 @@ in
> [...]
> +    # enabled (also see the config.nscd.enable description).
> +    # While there is already an assertion in place complaining loudly about
> +    # having nssModules configured and nscd disabled, for some reason we still
> +    # check for nscd being enabled before adding to nssModules.
> +    system.nssModules = optional config.services.nscd.enable systemd.out;
> +    system.nssDatabases = mkIf config.services.nscd.enable {
> +      hosts = (mkMerge [
> +        ["mymachines"]

```suggestion
        [ "mymachines" ]
```

Same below
