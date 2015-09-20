From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broadcom drivers don't compile with linuxPackages_4_2
Date: Sun, 20 Sep 2015 20:45:16 +0000
Message-ID: <9948.c141833054@nixpkgs.nixlore.dev>
In-Reply-To: <9948@nixpkgs.nixlore.dev>
References: <9948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9948#issuecomment-141833054
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we'll want to add the following to `pkgs/os-specific/linux/kernel/common-config.nix`:

``` nix
${if versionAtLeast version "3.17" then ''
  BRCMFMAC_SDIO y
  BRCMFMAC_USB y
  BRCMFMAC_PCIE y
''}
```

That way `brcmfmac` should work without the user needing to customize their kernel. I think I'll open a PR shortly.
