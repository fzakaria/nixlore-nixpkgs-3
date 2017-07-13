From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce plugins aren't found on reboot
Date: Thu, 13 Jul 2017 19:38:55 +0000
Message-ID: <27339.c315180641@nixpkgs.nixlore.dev>
In-Reply-To: <27339@nixpkgs.nixlore.dev>
References: <27339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27339#issuecomment-315180641
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, `switch` executes the *activation* process, which means impure changes outside of the Nix store can take place, such as starting/stopping services.

Do you have XFCE configured in `configuration.nix`? Something like this:

```
  services.xserver = {
        # Enable the X11 windowing system.
        enable = true;
        layout = "us";

        desktopManager.xfce.enable = true;
  };
```

Do you have any XFCE packages installed in your profile (installed via `nix-env`), rather than system wide? You can check with `nix-env -q --installed`.
