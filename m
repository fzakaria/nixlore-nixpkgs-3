From: "voanhduy1512" <voanhduy1512@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asus-wmi-sensors: init at 0.0.1
Date: Mon, 06 Jan 2020 09:15:43 +0000
Message-ID: <75885.c571063576@nixpkgs.nixlore.dev>
In-Reply-To: <75885@nixpkgs.nixlore.dev>
References: <75885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75885#issuecomment-571063576
X-GitHub-Login: voanhduy1512
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @voanhduy1512 hey, I've been looking exactly for it ;) could you please share how are you enabling it in your configuration.nix to make it work?
> 
> Thanks

Hi, If you using this PR, I have these 2 lines in my `configuration.nix` to make it work

```nix
{ config, pkgs, ... }: {
    # ...
    boot.kernelModules = [ "asus_wmi_sensors" ];
    boot.extraModulePackages = [ pkgs.linuxPackages.asus-wmi-sensors ];
    # ...
}
```
