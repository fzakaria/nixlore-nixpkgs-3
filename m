From: "k0001" <k0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `zoom-us` fixes
Date: Tue, 27 Jun 2017 18:37:30 +0000
Message-ID: <26596.c311447160@nixpkgs.nixlore.dev>
In-Reply-To: <26596@nixpkgs.nixlore.dev>
References: <26596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26596#issuecomment-311447160
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case `swrast_dri.so` seems to come from `mesa`. Maybe you need to get that installed?
 
```
[k@z1:~]$ readlink -f /run/opengl-driver/lib/dri/swrast_dri.so
/nix/store/zh6v7amxyws1y6pfa7hcwhb3wph90yqc-mesa-noglu-17.0.7-drivers/lib/dri/gallium_dri.so
```

Also, I'm not sure if this is necessary, but with NVidia I never know: Maybe the 32 bit versions of some of these libs are required?

```
hardware.opengl.driSupport32Bit = true;                                                                                                                                        
hardware.opengl.extraPackages = with pkgs; [ vaapiIntel libvdpau-va-gl vaapiVdpau ];                                                                                           
hardware.opengl.extraPackages32 = with (pkgs.pkgsi686Linux); [ vaapiIntel libvdpau-va-gl vaapiVdpau ];
```

(I'm guessing, I don't really know what's going on here)
