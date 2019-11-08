From: "uvNikita" <uvNikita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vaapi doesn't work on intel (nixos 19.09)
Date: Fri, 08 Nov 2019 10:27:18 +0000
Message-ID: <71109.c551534576@nixpkgs.nixlore.dev>
In-Reply-To: <71109@nixpkgs.nixlore.dev>
References: <71109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71109#issuecomment-551534576
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get working vaapi with this configuration on 19.09:

```
    hardware.opengl = {
      driSupport = true;
      driSupport32Bit = true;
      s3tcSupport = true;
      extraPackages = with pkgs; [
        vaapiIntel
        intel-media-driver
      ];
    };
    environment.sessionVariables.LIBVA_DRIVER_NAME = "iHD";
```
