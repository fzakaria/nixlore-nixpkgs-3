From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Infinite recursion on "pkgs" caused by hardware/video/amdgpu-pro.nix and hardware/video/ati.nix
Date: Mon, 04 Feb 2019 13:22:03 +0000
Message-ID: <55199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55199
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Both of the below example gists causes `infinite recursion encountered, at nixpkgs/lib/modules.nix:336:9`

https://gist.github.com/srhb/56f8efa1798ae25be3ae7f41432427e3
https://gist.github.com/johanot/6df3e8a4028766ccd19b6a6f3874e426

The `vmware-guest` module sets `xserver.videoDrivers` and `xserver.videoDrivers` is queried by video driver modules.

The root cause seems to be that modules: `hardware/video/ati.nix` and `hardware/video/amdgpu-pro.nix` modifies `nixpkgs.config.xorg.abiCompat` and thus causes recursion on `pkgs`. (thanks to @srhb)

It seems wrong that these modules can cause those failures at such very unrelated locations, but I don't know enough about the module system nor the mentioned modules in particular to suggest how to fix the issues - or whether they are even fixable.

### Steps to reproduce

`nix-instantiate` the gists mentioned above. 

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.81, NixOS, 18.09.1373.50fb6820759 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55199
