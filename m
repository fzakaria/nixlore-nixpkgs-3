From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Fri, 21 Aug 2026 04:19:05 +0000
Message-ID: <371092.rc3827228744@nixpkgs.nixlore.dev>
In-Reply-To: <371092.patch.387fdf343c75@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev> <371092.patch.387fdf343c75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#discussion_r3827228744
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260821041905.tf5Zs6btHbipDM_i7C65pEb1KwlnYdwbr-R_ffGgSBc@z>

> diff --git a/pkgs/by-name/ml/mlibc/package.nix b/pkgs/by-name/ml/mlibc/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +      # This mlibc-gcc uses a specs file to wrap the host's one. It's a hack,
> +      # we don't use it.
> +      rm $out/bin/mlibc-gcc $out/lib/mlibc-gcc.specs
> +    ''
> +    + ''
> +      # some mlibc headers depend on linux headers
> +      # scsi/* is provided by mlibc
> +      find ${linuxHeaders}/include -maxdepth 1 ! -name 'scsi' -exec ln -s {} $dev/include \;

`find` also emits its starting directory here, so this creates symlinks like `$dev/include/include -> ${linuxHeaders}/include`. Please add `-mindepth 1`.

```suggestion
      find ${linuxHeaders}/include -mindepth 1 -maxdepth 1 ! -name 'scsi' -exec ln -s {} $dev/include \;
```
