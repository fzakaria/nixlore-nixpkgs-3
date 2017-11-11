From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: append install_rpath via patchelf
Date: Sat, 11 Nov 2017 05:22:15 +0000
Message-ID: <31436.rc150375360@nixpkgs.nixlore.dev>
In-Reply-To: <31436.patch.aebc2b8911ba@nixpkgs.nixlore.dev>
References: <31436@nixpkgs.nixlore.dev> <31436.patch.aebc2b8911ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31436#discussion_r150375360
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/meson/depfixer_patchelf.py b/pkgs/development/tools/build-managers/meson/depfixer_patchelf.py
> @@ -0,0 +1,35 @@
> [...]
> +        print(_patchelf('--print-rpath', self.bfile) or 'This file does not have a runpath.')
> +
> +    def fix_rpath(self, install_rpath):
> +        if install_rpath:
> +            old_rpath = _patchelf('--print-rpath', self.bfile)
> +            if old_rpath:
> +                new_rpath = old_rpath + b':' + bytes(install_rpath, 'utf-8')
> +                if len(old_rpath) < len(new_rpath):

Is not this always true?
