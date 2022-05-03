From: "adamlwgriffiths" <adamlwgriffiths@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirtd: impossible to add hooks
Date: Tue, 03 May 2022 05:21:32 +0000
Message-ID: <51152.c1115749067@nixpkgs.nixlore.dev>
In-Reply-To: <51152@nixpkgs.nixlore.dev>
References: <51152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51152#issuecomment-1115749067
X-GitHub-Login: adamlwgriffiths
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Still not stale, I'm just running into this now.

Solution for now is to expose the packages you need so your scripts can run them.
My poor example is [here](https://github.com/adamlwgriffiths/nix-configs/blob/master/nixos/profiles/virtualisation-gpu-passthrough.nix)

Direct excerpt:
```
  # Add binaries to path so that hooks can use it
  # without this you just get silent hook failures
  systemd.services.libvirtd = {
    path = let
      env = pkgs.buildEnv {
        name = "qemu-hook-env";
        paths = with pkgs; [
          bash
          libvirt
          kmod
          systemd
        ];
      };
    in [ env ];
  };
```

This let me run my bash hooks on vm start/suspend/stop.
