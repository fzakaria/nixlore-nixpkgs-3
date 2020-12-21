From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screen tearing with DRI3 enabled on Intel
Date: Mon, 21 Dec 2020 07:46:12 +0000
Message-ID: <19231.c748822271@nixpkgs.nixlore.dev>
In-Reply-To: <19231@nixpkgs.nixlore.dev>
References: <19231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19231#issuecomment-748822271
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, right: it's because the override is replacing the whole `xorg` set with `{ xf86videointel = ...; }`.
Try this:
```nix
{
  nixpkgs.overlays = lib.singleton (self: super:
  { xorg = super.xorg // {
      xf86videointel = super.xorg.xf86videointel.overrideAttrs (old: {
        src = fetchGit {
          url = "https://gitlab.freedesktop.org/xorg/driver/xf86-video-intel.git";
          rev = "a511f22cdec56504913b457a2e60dafee8e2b570";
        };
      });
    };
  });

}
```
