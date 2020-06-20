From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Use zstd for ISO and SD images
Date: Sat, 20 Jun 2020 15:15:17 +0000
Message-ID: <85947.c647008296@nixpkgs.nixlore.dev>
In-Reply-To: <85947@nixpkgs.nixlore.dev>
References: <85947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85947#issuecomment-647008296
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@prusnak I wonder wether 8a675956362b9873d7b771e1f86848f6aff612fe is necessary. The cost here is that this broke cross building of NixOS systems for me, as `zstd` currently doesn't cross compile. Also this increases closure size for every NixOS system, even if it is never needed.

I guess it is needed at runtime of the system to decrypt the install ISO/image? Couldn't we include it conditionally in 

```
nixos/modules/installer/cd-dvd/sd-image.nix
nixos/modules/installer/cd-dvd/iso-image.nix
```
like

```nix
{
  environment.systemPackages = lib.optional config.isoImage.compressImage [ pkgs.zstd ];
}
```

?
