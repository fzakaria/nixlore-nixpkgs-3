From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvidia: prime render offload
Date: Sat, 12 Oct 2019 17:52:00 +0000
Message-ID: <66601.c541347224@nixpkgs.nixlore.dev>
In-Reply-To: <66601@nixpkgs.nixlore.dev>
References: <66601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66601#issuecomment-541347224
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ninlives 
```
  hardware.nvidia.prime.sync.enable = true;
  hardware.nvidia.prime.offload.enable = true;
```
You can't have both. Remove `hardware.nvidia.prime.sync.enable = true;` rebuild and reboot

BTW `nvidia-settings` most likely should be run as `LD_LIBRARY_PATH=/run/opengl-driver/lib nvidia-settings`

@eadwu 
Please add assertion that `sync` and `offload` shouldn't be used at the same time. Here is an example https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/audio/jack.nix#L215
