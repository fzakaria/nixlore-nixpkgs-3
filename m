From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce4-power-man crash on resume from suspend
Date: Sun, 20 May 2018 22:47:47 +0000
Message-ID: <8595.c390518761@nixpkgs.nixlore.dev>
In-Reply-To: <8595@nixpkgs.nixlore.dev>
References: <8595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8595#issuecomment-390518761
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want a workaround (not a fix), add this to `/etc/nixos/configuration.nix` and rebuild:

```nix
{
  nixpkgs.overlays = [(final: previous: {
    xfce = previous.xfce // {
      xfce4-power-manager = final.xfce.xfce4_power_manager_gtk3;
    };
  })]; 
}
```

(That said, I'd recommend GNOME :-)
