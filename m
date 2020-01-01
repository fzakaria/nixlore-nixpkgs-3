From: "teal77" <teal77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Updated Realtek wifi codes (rtlwifi_new-extended)
Date: Wed, 01 Jan 2020 10:12:38 +0000
Message-ID: <65435.c570039807@nixpkgs.nixlore.dev>
In-Reply-To: <65435@nixpkgs.nixlore.dev>
References: <65435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65435#issuecomment-570039807
X-GitHub-Login: teal77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  boot.kernelPackages = pkgs.linuxPackages_latest;
  boot.extraModulePackages = with config.boot.kernelPackages;[ (rtlwifi_new.overrideAttrs (oldAttrs: rec {
      src = pkgs.fetchFromGitHub {
    "owner" = "lwfinger";
    "repo" = "rtlwifi_new";
    "rev" = "e3260995279100d7ec9addc407922ce895a93cea";
    "sha256" = "19hhjzjlwpg3bk4fr3sl0lbrwnn24ccxxfmrrbh0zkhh4ppds05k";
  };
    })) ];

  #optionally set any extra config for your drivers
  boot.extraModprobeConfig = ''
    options rtl8723de ant_sel=2
  '';
```

Solved it. The override I made in general packages list didn't apply to kernel packages. Also I was using `linuxPackages_latest` kernel and the override was for the default kernel.
As the [wiki](https://nixos.wiki/wiki/Linux_kernel#Custom_kernel_modules) says, you need to be careful when using a different kernel.
