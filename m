From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cursor is too tiny on HiDPI displays
Date: Wed, 06 Nov 2019 17:03:55 +0000
Message-ID: <34603.c550405277@nixpkgs.nixlore.dev>
In-Reply-To: <34603@nixpkgs.nixlore.dev>
References: <34603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34603#issuecomment-550405277
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case it helps anyone, here are the options I set for my hidpi machine:

```nix
{
  environment.variables = {
    GDK_SCALE = "2";
    GDK_DPI_SCALE = "0.5";
    QT_AUTO_SCREEN_SCALE_FACTOR = "1";
  };

  services.xserver.dpi = 227;
}
```

For the cursor, I currently use this for home-manager (under `home-manager.users.ajanse`):

```nix
{
  xsession.pointerCursor = {
    name = "Vanilla-DMZ";
    package = pkgs.vanilla-dmz;
    size = 128;
  };
}
```

But I think I think I used to use the non-home-manager code:
```nix
{
  displayManager.lightdm.greeters.gtk.cursorTheme = {
    name = "Vanilla-DMZ";
    package = pkgs.vanilla-dmz;
    size = 64;
  };
}
```

Assuming the nobody wants tiny scaling on a hidpi screen, is there a reason that the above options aren't the default in NixOS when `services.xserver.dpi` is above a certain value?
