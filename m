From: "bundle359" <bundle359@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plex can't utilize hardware acceleration
Date: Mon, 26 Oct 2020 13:35:53 +0000
Message-ID: <64098.c716549935@nixpkgs.nixlore.dev>
In-Reply-To: <64098@nixpkgs.nixlore.dev>
References: <64098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64098#issuecomment-716549935
X-GitHub-Login: bundle359
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also not seeing hardware acceleration using plex. I'm using the configuration below

```
  hardware.opengl = {
    driSupport32Bit = true;
    extraPackages = with pkgs; [ vaapiIntel libvdpau-va-gl vaapiVdpau intel-ocl ];
    extraPackages32 = with pkgs.pkgsi686Linux; [ libva vaapiIntel libvdpau-va-gl vaapiVdpau ];
  };
  services.plex = {
    enable = true;
    openFirewall = true;
  };
```

I have a 970gtx which should be capable of NVENC
