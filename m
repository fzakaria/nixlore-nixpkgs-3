From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proot-termux: init at 20190505 (termux fork of proot)
Date: Fri, 09 Aug 2019 21:19:18 +0000
Message-ID: <65831.rc312651358@nixpkgs.nixlore.dev>
In-Reply-To: <65831.patch.28d8df0b572e@nixpkgs.nixlore.dev>
References: <65831@nixpkgs.nixlore.dev> <65831.patch.28d8df0b572e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65831#discussion_r312651358
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/proot/termux.nix b/pkgs/tools/system/proot/termux.nix
> @@ -0,0 +1,23 @@
> [...]
> +    rev = "0717de26d1394fec3acf90efdc1d172e01bc932b";
> +    sha256 = "1g0r3a67x94sgffz3gksyqk8r06zynfcgfdi33w6kzxnb03gbm4m";
> +  };
> +
> +  meta.homepage = https://github.com/termux/proot;
> +  meta.description = "Termux fork of proot, a user-space implementation of "
> +    + "chroot, mount --bind and binfmt_misc";
> +  meta.maintainers = [ stdenv.lib.maintainers.jorsn ] ++ old.meta.maintainers;

Use this (and fill out the `platforms` and `license` fields as well)
```nix
{
  meta = {
    homepage = ...;
    description = ...;
    maintainers = ...;
    platforms = ...;
    license = ...;
  };
}
```
