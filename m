From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Mathematica: 11.3.0 -> 12.0.0
Date: Sun, 30 Jun 2019 13:47:34 +0000
Message-ID: <63843.rc298835179@nixpkgs.nixlore.dev>
In-Reply-To: <63843.rc298251241@nixpkgs.nixlore.dev>
References: <63843@nixpkgs.nixlore.dev> <63843.rc298251241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63843#discussion_r298835179
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mathematica/default.nix b/pkgs/applications/science/math/mathematica/default.nix
> @@ -0,0 +1,147 @@
> [...]
> +
> +    # Fix xkeyboard config path for Qt
> +    for path in mathematica Mathematica; do
> +      sed -i -e "2iexport QT_XKB_CONFIG_ROOT=\"${xkeyboard_config}/share/X11/xkb\"\n" $path
> +    done
> +  '';
> +
> +  preFixup = ''

I got this error when I tried to resolve this issue:

```
searching for dependencies of /nix/store/wamni5hkz0ic30wn41gpf5p947lhdgja-mathematica-11.3.0/libexec/Mathematica/SystemFiles/Libraries/Linux-x86-64/libmkl_ao_worker.so                                                                                                  
  libcoi_device.so.0 -> not found!                                                                                                  
  libiomp5.so -> found: /nix/store/wamni5hkz0ic30wn41gpf5p947lhdgja-mathematica-11.3.0/libexec/Mathematica/SystemFiles/Libraries/Linux-x86-64/libiomp5.so
```

After doing some search, I found that `libcoi_device.so.0` was part of Intel Manycore Platform Software Stack. It can be downloaded from [here](https://software.intel.com/en-us/articles/intel-manycore-platform-software-stack-mpss#lx38rel).

Do we introduce such a set of packages for Mathematica? I'm not sure how many to add yet.
