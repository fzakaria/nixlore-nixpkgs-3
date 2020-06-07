From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Black screen with amdgpu
Date: Sun, 07 Jun 2020 04:09:38 +0000
Message-ID: <54050.c640153966@nixpkgs.nixlore.dev>
In-Reply-To: <54050@nixpkgs.nixlore.dev>
References: <54050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54050#issuecomment-640153966
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp I just use here Ryzen 2400g and first I get black screen till I edit grub line to add nomodeline.

Then X starts stubbern in vesa mode no matter what I do using 20.03.

```
  nixpkgs.config.allowUnfree = true;
  boot.kernelPackages = pkgs.linuxPackages_latest;
  services.xserver.videoDrivers = ["amdgpu" "radeon" "cirrus" "vesa" "vmware" "modesetting" ];
  hardware.cpu.amd.updateMicrocode = true;
  environment.systemPackages = with pkgs; [
...microcodeAmd radeontop xorg.xf86videoamdgpu
];
```
