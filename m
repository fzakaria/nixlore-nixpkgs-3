From: "DerTim1" <DerTim1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap: enable module support
Date: Mon, 24 Oct 2016 12:54:28 +0000
Message-ID: <19288.c255732042@nixpkgs.nixlore.dev>
In-Reply-To: <19288@nixpkgs.nixlore.dev>
References: <19288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19288#issuecomment-255732042
X-GitHub-Login: DerTim1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. The built failed on NixOS Master with enabled Apache2 with php7.0

> impure path /usr/local/lib used in link
> collect2: error: ld returned 1 exit status
> make: **\* [Makefile:167: libphp7.la] Error 1
> builder for ‘/nix/store/ahp4inn6kj7y6xlglhnx49ckb2lnhv48-php-7.0.11.drv’ failed with exit code 2
> cannot build derivation ‘/nix/store/zrp9ywa0vwjwriq4cf8nnvc3ywa3970y-httpd.conf.drv’: 1 dependencies couldn't be built
> cannot build derivation ‘/nix/store/a6aqq1in3bqx7n4if7955zqa33ldk248-php.ini.drv’: 1 dependencies couldn't be built
> cannot build derivation ‘/nix/store/0i4l25gard2a2ky7sjawrjrd36k4v8dx-unit-httpd.service.drv’: 1 dependencies couldn't be built
> cannot build derivation ‘/nix/store/n016imkkaa6z60v87ih56mawi9aq4jbq-system-units.drv’: 1 dependencies couldn't be built
> cannot build derivation ‘/nix/store/96a9jil4iczgarbrjjq4i9cpm77ax5c1-etc.drv’: 1 dependencies couldn't be built
> cannot build derivation ‘/nix/store/m9n59k0s2qp1rymmf0i2d7if5h60iq8m-nixos-system-nixoflukes-17.03.git.66d622f.drv’: 1 dependencies couldn't be built
> error: build of ‘/nix/store/m9n59k0s2qp1rymmf0i2d7if5h60iq8m-nixos-system-nixoflukes-17.03.git.66d622f.drv’ failed

With `openldap enableModules = false`, this issue is gone. So I think it's a good idea to have two openldap package names in `all-packages.nix`
