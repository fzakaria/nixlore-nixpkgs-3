From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] salt: 2016.11.5 -> 2017.7.1, patch fix
Date: Tue, 12 Sep 2017 08:33:51 +0000
Message-ID: <29020.rc138283893@nixpkgs.nixlore.dev>
In-Reply-To: <29020.patch.a5b8c0c2de7c@nixpkgs.nixlore.dev>
References: <29020@nixpkgs.nixlore.dev> <29020.patch.a5b8c0c2de7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29020#discussion_r138283893
X-GitHub-Login: Mic92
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

What if `libcrypto` would be in LD_PRELOAD of salt executable on nixos?
