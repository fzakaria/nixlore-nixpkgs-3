From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] salt: 2016.11.5 -> 2017.7.1, patch fix
Date: Tue, 12 Sep 2017 10:17:25 +0000
Message-ID: <29020.rc138307341@nixpkgs.nixlore.dev>
In-Reply-To: <29020.rc138283893@nixpkgs.nixlore.dev>
References: <29020@nixpkgs.nixlore.dev> <29020.rc138283893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29020#discussion_r138307341
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/salt/fix-libcrypto-loading.patch b/pkgs/tools/admin/salt/fix-libcrypto-loading.patch
> @@ -1,11 +1,14 @@
> [...]
>               lib = lib[0] if len(lib) > 0 else None
> --        if lib:
> --            return cdll.LoadLibrary(lib)
> -+        return cdll.LoadLibrary('@libcrypto@')
> +         if lib:
> +             return cdll.LoadLibrary(lib)
> ++        else:
> ++            return cdll.LoadLibrary('@libcrypto@')

Unfortunately, python dll loading library doesn't support LD_PRELOAD and LD_LIBRARY_PATH. @domenkozar has [found it's implementation](https://github.com/python/cpython/blob/2.7/Lib/ctypes/util.py#L237) when investigated https://github.com/NixOS/nixpkgs/issues/7307. We should patch python then...
