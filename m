From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11: 440.59 -> 440.64
Date: Sun, 05 Apr 2020 11:47:22 +0000
Message-ID: <84163.rc403690302@nixpkgs.nixlore.dev>
In-Reply-To: <84163.patch.408de509cc0c@nixpkgs.nixlore.dev>
References: <84163@nixpkgs.nixlore.dev> <84163.patch.408de509cc0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84163#discussion_r403690302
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

```suggestion
      patches = [
        (fetchpatch {
          url = "https://raw.githubusercontent.com/Frogging-Family/nvidia-all/b144bdc05c4d052add4d0e3e7844d2dadf2d43b1/patches/linux-version.diff";
          sha256 = "12ybid6fvmakfkidfp5m7lr5h3wpb0mr944s36y066krvmzi1gir";
        })
        (fetchpatch {
          url = "https://raw.githubusercontent.com/Frogging-Family/nvidia-all/b144bdc05c4d052add4d0e3e7844d2dadf2d43b1/patches/kernel-5.6.patch";
          sha256 = "05dljqgkyb2624461jmn9qpj6jj6diaww6zizzarizhyv78fq8bs";
        })
      ];
```
