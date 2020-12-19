From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screen tearing with DRI3 enabled on Intel
Date: Sat, 19 Dec 2020 15:14:53 +0000
Message-ID: <19231.c748486940@nixpkgs.nixlore.dev>
In-Reply-To: <19231@nixpkgs.nixlore.dev>
References: <19231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19231#issuecomment-748486940
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arximboldi `override` is for arguments of the package (ie options and dependencies), to change an attribute like `src` you have to use `overrideAttrs`, works similarly:
```nix
{
  nixpkgs.config.packageOverrides = pkgs: {
    xorg.xf86videointel = pkgs.xorg.xf86videointel.overrideAttrs (old: {
      src = fetchGit {
        url = "https://gitlab.freedesktop.org/xorg/driver/xf86-video-intel.git";
        rev = "a511f22cdec56504913b457a2e60dafee8e2b570";
      };
    });
  };
}
```
