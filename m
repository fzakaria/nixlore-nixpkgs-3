From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Mobile updates
Date: Mon, 19 Nov 2018 12:24:06 +0000
Message-ID: <50596.rc234598940@nixpkgs.nixlore.dev>
In-Reply-To: <50596.patch.74750dc67d0b@nixpkgs.nixlore.dev>
References: <50596@nixpkgs.nixlore.dev> <50596.patch.74750dc67d0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50596#discussion_r234598940
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/ndk-bundle/make_standalone_toolchain.py_18.patch b/pkgs/development/mobile/androidenv/ndk-bundle/make_standalone_toolchain.py_18.patch
> @@ -0,0 +1,72 @@
> [...]
> +             os.path.join(install_path, 'sysroot/usr/local/include'))
> ++        os.system('chmod -R +w "{}"'.format(install_path))
> +
> +     # I have no idea why we need this, but the old one does it too.
> +     copy_directory_contents(
> +         os.path.join(libcxxabi_dir, 'include'),
> +         os.path.join(install_path, 'include/llvm-libc++abi/include'))
> ++    os.system('chmod -R +w "{}"'.format(install_path))

here too.
