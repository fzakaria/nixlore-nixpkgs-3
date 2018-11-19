From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Mobile updates
Date: Mon, 19 Nov 2018 12:23:39 +0000
Message-ID: <50596.rc234598820@nixpkgs.nixlore.dev>
In-Reply-To: <50596.patch.74750dc67d0b@nixpkgs.nixlore.dev>
References: <50596@nixpkgs.nixlore.dev> <50596.patch.74750dc67d0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50596#discussion_r234598820
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/ndk-bundle/make_standalone_toolchain.py_18.patch b/pkgs/development/mobile/androidenv/ndk-bundle/make_standalone_toolchain.py_18.patch
> @@ -0,0 +1,72 @@
> [...]
> ++            os.system('chmod -R +w "{}"'.format(install_path))
> + 
> +     static_lib_path = os.path.join(sysroot, 'usr/lib', triple)
> +     static_lib_install = os.path.join(install_sysroot, 'usr/lib')
> +     if arch == 'x86_64':
> +         static_lib_install += '64'
> +     copy_directory_contents(static_lib_path, static_lib_install)
> ++    os.system('chmod -R +w "{}"'.format(install_path))

here too
