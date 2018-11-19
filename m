From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidiaLegacy340 broken on 18.09 with Linux 4.19.2
Date: Mon, 19 Nov 2018 15:06:19 +0000
Message-ID: <50707.c439923951@nixpkgs.nixlore.dev>
In-Reply-To: <50707@nixpkgs.nixlore.dev>
References: <50707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50707#issuecomment-439923951
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hashes are located at https://github.com/NixOS/nixpkgs/blob/release-18.09/pkgs/os-specific/linux/nvidia-x11/default.nix#L32

and can be generated like so:
```
# nix-prefetch-url http://us.download.nvidia.com/XFree86/Linux-x86_64/340.104/NVIDIA-Linux-x86_64-340.104.run
path is '/nix/store/0v30yddx1sdsj2cnzxfvdm8shisn3x8n-NVIDIA-Linux-x86_64-340.104.run'
18k65gx6jg956zxyfz31xdp914sq3msn665a759bdbryksbk3wds

# nix-prefetch-url http://us.download.nvidia.com/XFree86/Linux-x86_64/340.107/NVIDIA-Linux-x86_64-340.107.run
path is '/nix/store/5083hr9iscfzy6yrkldlzp0hbcvgaq84-NVIDIA-Linux-x86_64-340.107.run'
0pv9yv3x0kg9hfkmc50xb54ahxkbnyy2vyy4hj2h0s6m9sb5kqz3

# nix-prefetch-url http://us.download.nvidia.com/XFree86/Linux-x86/340.104/NVIDIA-Linux-x86-340.104.run
path is '/nix/store/i3xjphbmyxz2wwmkkw0cqy5zwhhcm47k-NVIDIA-Linux-x86-340.104.run'
1l8w95qpxmkw33c4lsf5ar9w2fkhky4x23rlpqvp1j66wbw1b473

# nix-prefetch-url http://us.download.nvidia.com/XFree86/Linux-x86/340.107/NVIDIA-Linux-x86-340.107.run
path is '/nix/store/x2ciqxw9br84hvbv32mnj9zdxl8bglgd-NVIDIA-Linux-x86-340.107.run'
0mh83affz6bim26ws7kkwwcfj2s6vkdy4d45hifsbshr82qd52wd

# nix-prefetch-url https://download.nvidia.com/XFree86/nvidia-settings/nvidia-settings-340.104.tar.bz2
path is '/nix/store/hqpgx82ak2xfk0l11f1gf7y8bf527cvp-nvidia-settings-340.104.tar.bz2'
1vvpqimvld2iyfjgb9wvs7ca0b0f68jzfdpr0icbyxk4vhsq7sxk

# nix-prefetch-url https://download.nvidia.com/XFree86/nvidia-settings/nvidia-settings-340.107.tar.bz2
path is '/nix/store/grm94883wjy8lknap52m9naqav9q5vb9-nvidia-settings-340.107.tar.bz2'
1rgaa24acdyqa1rqrx56293vxpskr792njqqpigqmps04llsx703

# nix-prefetch-url https://download.nvidia.com/XFree86/nvidia-persistenced/nvidia-persistenced-340.104.tar.bz2
path is '/nix/store/099v0vs4lgnsx8p9h3ds8l3jwh0jh8pd-nvidia-persistenced-340.104.tar.bz2'
0zqws2vsrxbxhv6z0nn2galnghcsilcn3s0f70bpm6jqj9wzy7x8

# nix-prefetch-url https://download.nvidia.com/XFree86/nvidia-persistenced/nvidia-persistenced-340.107.tar.bz2
path is '/nix/store/9x78zvjfl9wgdgmg6nlq01f4axxgx82f-nvidia-persistenced-340.107.tar.bz2'
0nwv6kh4gxgy80x1zs6gcg5hy3amg25xhsfa2v4mwqa36sblxz6l
```

Please try:
```
  legacy_340 = generic {
    version = "340.107";
    sha256_32bit = "0mh83affz6bim26ws7kkwwcfj2s6vkdy4d45hifsbshr82qd52wd";
    sha256_64bit = "0pv9yv3x0kg9hfkmc50xb54ahxkbnyy2vyy4hj2h0s6m9sb5kqz3";
    settingsSha256 = "1rgaa24acdyqa1rqrx56293vxpskr792njqqpigqmps04llsx703";
    persistencedSha256 = "0nwv6kh4gxgy80x1zs6gcg5hy3amg25xhsfa2v4mwqa36sblxz6l";
    useGLVND = false;

    patches = maybePatch_drm_legacy ++ [ ./vm_operations_struct-fault.patch ];
  };
```
