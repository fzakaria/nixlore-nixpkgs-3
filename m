From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rake: associated Gem is not exposed
Date: Thu, 30 Jan 2020 21:22:27 +0000
Message-ID: <78900.c580466014@nixpkgs.nixlore.dev>
In-Reply-To: <78900@nixpkgs.nixlore.dev>
References: <78900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78900#issuecomment-580466014
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `rake` derivation is only useful for its executable when you want to execute a Rakefile.
To get a Ruby that can find rake, use this:

    nix-shell -p 'ruby.withPackages (p: [ p.rake ])' --run 'ruby -rrake -e "p Rake::VERSION"'

Or for use in nix-shell:

```nix
let
  pkgs = import (fetchTarball {
    url = https://github.com/nixos/nixpkgs-channels/archive/690dd986b2349d2c9cd6437e820954ed400f37f7.tar.gz;
    sha256 = "0p7amn7raw5rahyxw3jq21378n7i7ld4122hm5dddlbcvmpw60p0";
  }) {};
in pkgs.mkShell {
  buildInputs = [
    (pkgs.ruby.withPackages (p: [ p.rake ]))
  ];
}
```

The `ruby.withPackages` will wrap Ruby with the appropriate `GEM_PATH` from a large selection of gems:

```
[nix-shell:~]$ cat $(which ruby)
#! /nix/store/715fljdrspphbdk255r729zxp4w7lcgk-bash-4.4-p23/bin/bash -e
export GEM_PATH='/nix/store/vcm0inyl5y59168ah5g7wy8z5bcfm2rm-ruby-gems/lib/ruby/gems/2.6.0'
exec "/nix/store/nni62pjp1f43x06hdd8mbxzspx7nsdqx-ruby-2.6.5/bin/ruby"  "$@"
```
