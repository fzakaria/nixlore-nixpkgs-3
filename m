From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixOS: keyboard not working after boot
Date: Wed, 04 Feb 2015 19:42:49 +0000
Message-ID: <6132.c72923884@nixpkgs.nixlore.dev>
In-Reply-To: <6132@nixpkgs.nixlore.dev>
References: <6132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6132#issuecomment-72923884
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try adding:

```
boot.kernelPackages = pkgs.linuxPackages_3_18;
nixpkgs.config.packageOverrides = pkgs: 
  { linux_3_18 = pkgs.linux_3_18.override {
      extraConfig =
        ''
          SONY_LAPTOP y
        '';
    };
  };
```

To your configuration.nix.
