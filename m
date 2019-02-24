From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [wip] Statically built Nix
Date: Sun, 24 Feb 2019 19:44:47 +0000
Message-ID: <56281.rc259637026@nixpkgs.nixlore.dev>
In-Reply-To: <56281.patch.f1a5fb805194@nixpkgs.nixlore.dev>
References: <56281@nixpkgs.nixlore.dev> <56281.patch.f1a5fb805194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56281#discussion_r259637026
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
> @@ -151,4 +155,19 @@ in {
> [...]
> +  };
> +
> +  curl = super.curl.override {
> +    gssSupport = false;
> +  };
> +
> +  nix = super.nix.overrideAttrs (_: {
> +    NIX_LDFLAGS = "-lssl -lbrotlicommon -lssh2 -lz -lnghttp2 -lcrypto";

I think the right way to do this would be patching the pkg-config files to include these libraries in the `Requires.private` section, as is done in:
```
$ nix-build -A brotli.dev && cat result-dev/lib/pkgconfig/libbrotlidec.pc
prefix=/nix/store/7i965pyrkqph3gwpfzswz35c6a1j1v5h-brotli-1.0.7
exec_prefix=/nix/store/7i965pyrkqph3gwpfzswz35c6a1j1v5h-brotli-1.0.7
libdir=/nix/store/iahrxydkznvf6z0q0hp0cp9nhrq1pkys-brotli-1.0.7-lib/lib
includedir=/nix/store/1qcykjlmxvvzgvvnyzsz7yii794m5rjv-brotli-1.0.7-dev/include

Name: libbrotlidec
URL: https://github.com/google/brotli
Description: Brotli decoder library
Version: 1.0.7
Libs: -L${libdir} -lbrotlidec
Requires.private: libbrotlicommon >= 1.0.2
Cflags: -I${includedir}
```
I haven't looked at this specific case too closely, but in general invoking `pkgconfig --static <args>` will also include the `Requires.private` sections for transitive link dependencies that are not needed in the dynamic variant.

For example, the `libssl.pc` has a `Requires.private` directive on `libcrypto`, which means you don't need to include `-lcrypto` on the linkline manually if you use `pkgconfig --static ssl`.
