From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] Flake support
Date: Mon, 11 Nov 2019 22:47:07 +0000
Message-ID: <68897.rc344944951@nixpkgs.nixlore.dev>
In-Reply-To: <68897.patch.a1fa9e65cab8@nixpkgs.nixlore.dev>
References: <68897@nixpkgs.nixlore.dev> <68897.patch.a1fa9e65cab8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68897#discussion_r344944951
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -0,0 +1,48 @@
> [...]
> +      systems = [ "x86_64-linux" "i686-linux" "x86_64-darwin" "aarch64-linux" ];
> +
> +      forAllSystems = f: lib.genAttrs systems (system: f system);
> +
> +    in
> +    {
> +      lib = lib // {
> +        nixosSystem = { modules, ... } @ args:

This function also already exists in as `pkgs.nixos`  (Can't hyperlink to it as `all-packages.nix` is too large for the UI).
Does it make sense to keep it there?

```nix
  nixos =
    configuration:
      let
        c = import (pkgs.path + "/nixos/lib/eval-config.nix") {
              inherit (pkgs.stdenv.hostPlatform) system;
              modules =
                [(
                  { lib, ... }: {
                    config.nixpkgs.pkgs = lib.mkDefault pkgs;
                  }
                )] ++ (
                  if builtins.isList configuration
                  then configuration
                  else [configuration]
                );
            };
      in
        c.config.system.build // c;
```
