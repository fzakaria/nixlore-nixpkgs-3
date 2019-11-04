From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: regression: thunderbird + enigmail not able to interact with gpg agent due to non-gui pinentry
Date: Mon, 04 Nov 2019 17:35:23 +0000
Message-ID: <72765.c549464156@nixpkgs.nixlore.dev>
In-Reply-To: <72765@nixpkgs.nixlore.dev>
References: <72765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72765#issuecomment-549464156
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Desktop manager is 

```
  services.xserver = {
    desktopManager.xfce4-14.enable = true;
  };
```

I tried adding 

```
  programs.gnupg.agent.pinentryFlavor = "gtk2";
```

and running `systemctl --user daemon-reload`. That didn't make the changes take effect. But then I did `gpgconf --kill gpg-agent` and it worked. Thanks for the tips.

It looks like that code `nixpkgs/nixos/modules/programs/gnupg.nix` needs to be updated to take into account xfce-4-14.
