From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/etc: Deterministic NixOS rw-etc mount ordering
Date: Sun, 27 Dec 2026 01:50:20 +0000
Message-ID: <570131.rc5063949817@nixpkgs.nixlore.dev>
In-Reply-To: <570131.patch.cd29dfc6307e@nixpkgs.nixlore.dev>
References: <570131@nixpkgs.nixlore.dev> <570131.patch.cd29dfc6307e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570131#discussion_r5063949817
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227015020.TxvDBM79w0yUlsAjcKu9iAZKv8Ipbt_Wj7I7Gfh0pus@z>

> diff --git a/nixos/tests/activation/etc-overlay-mutable.nix b/nixos/tests/activation/etc-overlay-mutable.nix
> @@ -53,6 +53,21 @@
> [...]
> +
> +    virtualisation.emptyDiskImages = [ 64 ];
> +    virtualisation.fileSystems."/.rw-etc" = {
> +      device = "/dev/vdb";
> +      fsType = "ext4";
> +      autoFormat = true;
> +      neededForBoot = true;
> +    };

Any reason for this not to just be a bind mount, just to avoid the FS / block device machinery? Like maybe:

```suggestion
    virtualisation.fileSystems."/.rw-etc" = {
      device = "/.rw-etc-source";
      fsType = "none";
      options = [ "bind" ];
      neededForBoot = true;
    };
```
