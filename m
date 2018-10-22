From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vaapi won't work with intel hd graphics
Date: Mon, 22 Oct 2018 11:32:08 +0000
Message-ID: <48807.c431808822@nixpkgs.nixlore.dev>
In-Reply-To: <48807@nixpkgs.nixlore.dev>
References: <48807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48807#issuecomment-431808822
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Where did you add the packages you mention?

It is not enough to include them in `environment.systemPackages`, you have to add them in `hardware.opengl.extraPackages`, e.g.:

```
  hardware.opengl = {
    enable = true;
    extraPackages = with pkgs; [
      vaapiIntel
      vaapiVdpau
      libvdpau-va-gl
    ];
    driSupport32Bit = true;
  };
```
