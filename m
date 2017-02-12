From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Configure Global Cursor Theme - Breeze, Paper, etc...
Date: Sun, 12 Feb 2017 03:14:09 +0000
Message-ID: <22652.c279193551@nixpkgs.nixlore.dev>
In-Reply-To: <22652@nixpkgs.nixlore.dev>
References: <22652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22652#issuecomment-279193551
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking here: https://nixos.org/nixos/options.html#lightdm

I think you can configure lightdm to use the Breeze theme by:

```nix
{
  services.xserver.displayManager.lightdm.greeters.gtk.iconTheme = {
    package = pkgs.gnome-breeze;
    name = "Breeze-gtk";
  };
}
```

or maybe using `services.xserver.displayManager.lightdm.greeters.gtk.theme.name` / `services.xserver.displayManager.lightdm.greeters.gtk.theme.package`
