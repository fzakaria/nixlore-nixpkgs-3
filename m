From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vfio: init module
Date: Sat, 10 Oct 2026 22:38:25 +0000
Message-ID: <570521.rc4239454008@nixpkgs.nixlore.dev>
In-Reply-To: <570521.patch.c9789d1cc261@nixpkgs.nixlore.dev>
References: <570521@nixpkgs.nixlore.dev> <570521.patch.c9789d1cc261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570521#discussion_r4239454008
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261010223825.eRwZX54k0PiKG_nycwODQ8fqo3HVLCgCeSPsMKACy-4@z>

> diff --git a/nixos/modules/virtualisation/vfio.nix b/nixos/modules/virtualisation/vfio.nix
> @@ -0,0 +1,123 @@
> [...]
> +
> +        An alternative is to blacklist these drivers using
> +        {option}`boot.blacklistedKernelModules`.
> +      '';
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {

```suggestion
  config = lib.mkIf cfg.enable {

  warnings = lib.optional (cfg.pciIDs == [ ]) ''
    virtualisation.vfio is enabled but no PCI IDs were specified.
    No devices will be bound to vfio-pci.
  '';

```
we place warnings and assertions in the beginning of config
