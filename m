From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate GNOME wayland support
Date: Wed, 26 Dec 2018 16:10:00 +0000
Message-ID: <32806.c449987334@nixpkgs.nixlore.dev>
In-Reply-To: <32806@nixpkgs.nixlore.dev>
References: <32806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32806#issuecomment-449987334
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to great work by @hedning, GNOME now supports Wayland by default.

Just the following should be enough:

```nix
{
  services.xserver = {
    enable = true;

    displayManager.gdm = {
      enable = true;
    };

    desktopManager.gnome3 = {
      enable = true;
    };
  };
}
```
