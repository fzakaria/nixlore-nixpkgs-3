From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Print a real hash in paths-from-graph printRegistration
Date: Tue, 16 Aug 2016 11:35:48 +0000
Message-ID: <17697.c240077101@nixpkgs.nixlore.dev>
In-Reply-To: <17697@nixpkgs.nixlore.dev>
References: <17697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17697#issuecomment-240077101
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following files use `Nix::` perl namespace in nixpkgs:

```
maintainers/scripts/copy-tarballs.pl:use Nix::Store;
maintainers/scripts/copy-tarballs.pl:isValidPath("/nix/store/aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa-foo"); # FIXME: forces Nix::Store initialisation
nixos/modules/installer/tools/nixos-install.sh:binary_caches=$(@perl@/bin/perl -I @nix@/lib/perl5/site_perl/*/* -e 'use Nix::Config; Nix::Config::readConfig; print $Nix::Config::config{"binary-caches"};')
```

Maybe we should name this issues as removal of nix+perl in nixpkgs?
