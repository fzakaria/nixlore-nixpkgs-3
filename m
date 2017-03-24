From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualbox VMs unable to open Pulseaudio device
Date: Fri, 24 Mar 2017 00:44:04 +0000
Message-ID: <24259.c288902045@nixpkgs.nixlore.dev>
In-Reply-To: <24259@nixpkgs.nixlore.dev>
References: <24259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24259#issuecomment-288902045
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Neither
```shell
LD_PRELOAD=/nix/store/z8xq71fmsdam7ffnrr7fvwawbih9pdvi-libpulseaudio-10.0/lib/libpulse.so.0
```
..nor..
```
LD_LIBRARY_PATH=/nix/store/z8xq71fmsdam7ffnrr7fvwawbih9pdvi-libpulseaudio-10.0/lib
```
..which are due to:
```shell
nix-store --query --references /run/current-system/sw/bin/VirtualBox | grep libpulseaudio | xargs printf "%s/lib/libpulse.so.0"
```
change the facts on the ground:  the `VBox.log` still contains the same failure to `dlopen()`...
