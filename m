From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Black screen with amdgpu
Date: Sun, 07 Jun 2020 19:11:18 +0000
Message-ID: <54050.c640265298@nixpkgs.nixlore.dev>
In-Reply-To: <54050@nixpkgs.nixlore.dev>
References: <54050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54050#issuecomment-640265298
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok I don't know how much of the lines are nessesary but what fixed it for me after trying like 20 kernel options was to replace the displayport cable with a hdmi cable...

It's strange if the cable is defect or not 1.4 compatible you would expect it not to work at all, not that it runs with vesa just fine more or less with full resolution... Maybe some displayport specific firmware things... I don't know but hdmi works without any kernelparams.

```
  nixpkgs.config.allowUnfree = true;
  services.xserver.modules = [pkgs.xorg.xf86videoamdgpu];
  hardware.enableRedistributableFirmware = true;
```

This are the last 3 things I have in my config now didn't test it without them, maybe do test later if any of them are needed.
