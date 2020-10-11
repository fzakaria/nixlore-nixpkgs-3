From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] improve obs-v4l2sink
Date: Sun, 11 Oct 2020 04:26:37 +0000
Message-ID: <85690.c706648092@nixpkgs.nixlore.dev>
In-Reply-To: <85690@nixpkgs.nixlore.dev>
References: <85690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85690#issuecomment-706648092
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Algram good question. i got the module loaded and `exclusive_caps` enabled with 

```
  boot.extraModulePackages = [ pkgs.linuxPackages_latest.v4l2loopback ];
  boot.kernelModules = [ "v4l2loopback" ];
  boot.extraModprobeConfig = ''
    options v4l2loopback exclusive_caps=1 video_nr=9 card_label="obs"
  '';
```
https://github.com/NixOS/nixpkgs/pull/84153#issuecomment-615217160

together with the home-manager from https://github.com/NixOS/nixpkgs/pull/85690#issuecomment-634934296 it works!

![Screenshot from 2020-10-11 06-44-14](https://user-images.githubusercontent.com/91113/95670589-913e3700-0b8d-11eb-8393-a577cc597ba6.png)

It would be nice to have documentation for this!
