From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11: 440.59 -> 440.64
Date: Sun, 05 Apr 2020 20:17:34 +0000
Message-ID: <84163.rc403751642@nixpkgs.nixlore.dev>
In-Reply-To: <84163.rc403690302@nixpkgs.nixlore.dev>
References: <84163@nixpkgs.nixlore.dev> <84163.rc403690302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84163#discussion_r403751642
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -22,10 +22,12 @@ rec {
> [...]
> -      settingsSha256 = "0vxhmirqzyav5ljf0f04yk0az48ir5v0817dq9z9kyqfdvnby93g";
> -      persistencedSha256 = "0npjh7nashasydp8q6bbcp21w8fc1dycgjy50ics775hjnvm61qn";
> +      version = "440.64";
> +      sha256_64bit = "0xbm1dh95kz8h4d62pql2wmvw2gbgc7iif2bkixbnqijl4dryg71";
> +      settingsSha256 = "1vdir8a8cky4kmipqsbyjhjn0aqbwgzsxq73hafikrp5n4nbclfh";
> +      persistencedSha256 = "0lcnila7xyl5r87c88sq2fn5k6ylmdf1bk2wcvm6aw5x6pmnrkgi";
> +
> +      patches = [ ./patches/linux-version.patch ./patches/kernel-5.6.patch ];

Okay, then:
```suggestion
      patches = [
        (fetchpatch {
          url = "https://raw.githubusercontent.com/Frogging-Family/nvidia-all/master/patches/linux-version.diff";
          sha256 = "0xp76ydxjf1ghpnl733gw9lx7428zxp2ys2ssw518xqpkkb8vnqp";
          stripLen = 1;
          extraPrefix = "kernel/";
        })
        (fetchpatch {
          url = "https://raw.githubusercontent.com/Frogging-Family/nvidia-all/master/patches/kernel-5.6.patch";
          sha256 = "0blpgrjdh72k6gzkqs5l0i57bz0z4vi5519bl07l9vx1ws1ssahc";
          stripLen = 1;
          extraPrefix = "kernel/";
        })
      ];
```
Anything else?
