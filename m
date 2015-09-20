From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broadcom drivers don't compile with linuxPackages_4_2
Date: Sun, 20 Sep 2015 20:19:22 +0000
Message-ID: <9948.c141830880@nixpkgs.nixlore.dev>
In-Reply-To: <9948@nixpkgs.nixlore.dev>
References: <9948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9948#issuecomment-141830880
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, this is relevant: https://nixos.org/wiki/How_to_tweak_Linux_kernel_config_options

(What's sort of sad is that I helped write some of that content. Poor memory...)

Something like the following should work, I think:

```
nixpkgs.config.packageOverrides = super: let self = super.pkgs; in rec
  {
    linux_4_2 = super.linux_4_2.override {
      extraConfig = "BRCMFMAC_PCIE y";
    };
  };
```

(I found the config option here: http://cateee.net/lkddb/web-lkddb/BRCMFMAC_PCIE.html)
