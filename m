From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pbis-open: init at 9.1.0
Date: Wed, 13 Nov 2019 10:01:51 +0000
Message-ID: <73282.rc345665968@nixpkgs.nixlore.dev>
In-Reply-To: <73282.patch.afebf1ee45ea@nixpkgs.nixlore.dev>
References: <73282@nixpkgs.nixlore.dev> <73282.patch.afebf1ee45ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73282#discussion_r345665968
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pbis/default.nix b/pkgs/tools/security/pbis/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  '';
> +  outputs = [ "out" "sys" ];
> +
> +  meta = with stdenv.lib; {
> +    description = "BeyondTrust AD Bridge Open simplifies the process of joining non-Microsoft hosts to Active Directory domains";
> +    homepage = "https://github.com/BeyondTrust/pbis-open";
> +    license = with licenses; [ gpl2 lgpl21 ];
> +    platforms = with platforms; darwin ++ linux ++ freebsd;

may want to make this this x86_64 variants of each:
```
configure flags: --prefix=/nix/store/57iw70y1vm0mznlkwzab32nz2564n0gy-pbis-open-9.1.0 --bindir=/nix/store/57iw70y1vm0mznlkwzab32nz2564n0gy-pbis-open-9.1.0/bin --sbindir=/nix/store/57iw70y1vm0mznlkwzab32nz2564n0gy-pbis-open-9.1.0/sbin --includedir=/nix/store/57iw70y1vm0mznlkwzab32nz2564n0gy-pbis-open-9.1.0/include --oldincludedir=/nix/store/57iw70y1vm0mznlkwzab32nz2564n0gy-pbis-open-9.1.0/include --mandir=/nix/store/57iw70y1vm0mznlkwzab32nz2564n0gy-pbis-open-9.1.0/share/man --infodir=/nix/store/57iw70y1vm0mznlkwzab32nz2564n0gy-pbis-open-9.1.0/share/info --docdir=/nix/store/57iw70y1vm0mznlkwzab32nz2564n0gy-pbis-open-9.1.0/share/doc/ --libdir=/nix/store/57iw70y1vm0mznlkwzab32nz2564n0gy-pbis-open-9.1.0/lib --libexecdir=/nix/store/57iw70y1vm0mznlkwzab32nz2564n0gy-pbis-open-9.1.0/libexec --localedir=/nix/store/57iw70y1vm0mznlkwzab32nz2564n0gy-pbis-open-9.1.0/share/locale --docdir=/nix/store/57iw70y1vm0mznlkwzab32nz2564n0gy-pbis-open-9.1.0/share/doc --mandir=/nix/store/57iw70y1vm0mznlkwzab32nz2564n0gy-pbis-open-9.1.0/share/doc/man --datadir=/nix/store/57iw70y1vm0mznlkwzab32nz2564n0gy-pbis-open-9.1.0/share --lw-initdir=/nix/store/57iw70y1vm0mznlkwzab32nz2564n0gy-pbis-open-9.1.0/etc/init.d CFLAGS=-O --selinux=no --build-isas=x86_64 --fail-on-warn=no --lw-bundled-libs=linenoise-mob\ tomlc99\ opensoap\ krb5\ cyrus-sasl\ curl\ openldap
           [makekit] initializing
          [platform] ERROR: unknown architecture: aarch64
builder for '/nix/store/b08ixkgkjw72liv64903msr9lgdccvbd-pbis-open-9.1.0.drv' failed with exit code 1
error: build of '/nix/store/b08ixkgkjw72liv64903msr9lgdccvbd-pbis-open-9.1.0.drv' failed
```
