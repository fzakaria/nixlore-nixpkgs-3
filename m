From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: add the selectorFunction type
Date: Thu, 07 Mar 2019 22:53:19 +0000
Message-ID: <44601.c470732664@nixpkgs.nixlore.dev>
In-Reply-To: <44601@nixpkgs.nixlore.dev>
References: <44601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44601#issuecomment-470732664
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I  don't get "serializability" argument. As of now we can't get plain JSON out of configuration
```
$ nix-instantiate --eval -E 'with import <nixpkgs/nixos> { configuration.boot.isContainer = true; }; 
      config' --strict
trace: lib.zip is deprecated, use lib.zipAttrsWith instead
trace: `mkStrict' is obsolete; use `mkOverride 0' instead.
trace: `lib.nixpkgsVersion` is deprecated, use `lib.version` instead!
trace: types.optionSet is deprecated; use types.submodule instead
trace: `types.list` is deprecated; use `types.listOf` instead
trace: Warning: `showVal` is deprecated and will be removed in the next release, please use `traceSeqN`
trace: WARNING: `stdenv.isArm` is deprecated after 18.03. Please use `stdenv.isAarch32` instead
trace: WARNING: `stdenv.isArm` is deprecated after 18.03. Please use `stdenv.isAarch32` instead
trace: WARNING: `stdenv.isArm` is deprecated after 18.03. Please use `stdenv.isAarch32` instead
trace: WARNING: `stdenv.isArm` is deprecated after 18.03. Please use `stdenv.isAarch32` instead
trace: WARNING: `stdenv.isArm` is deprecated after 18.03. Please use `stdenv.isAarch32` instead
trace: WARNING: `stdenv.isArm` is deprecated after 18.03. Please use `stdenv.isAarch32` instead
trace: WARNING: `stdenv.isArm` is deprecated after 18.03. Please use `stdenv.isAarch32` instead
trace: WARNING: `stdenv.isArm` is deprecated after 18.03. Please use `stdenv.isAarch32` instead
trace: WARNING: `stdenv.isArm` is deprecated after 18.03. Please use `stdenv.isAarch32` instead
trace: WARNING: `stdenv.isArm` is deprecated after 18.03. Please use `stdenv.isAarch32` instead
trace: WARNING: `stdenv.isArm` is deprecated after 18.03. Please use `stdenv.isAarch32` instead
error: enum-0.4.7 not supported for interpreter python3.7
(use '--show-trace' to show detailed location information)
```
```
$ nix-instantiate --eval -E 'with import <nixpkgs/nixos> { configuration.boot.isContainer = true; }; 
        config.services' --strict
error: The option `services.networking.websockify.sslCert' is used but not defined.
(use '--show-trace' to show detailed location information)
```
```
$ nix-instantiate --eval -E 'with import <nixpkgs/nixos> { configuration.boot.isContainer = true; }; 
      config.assertions' --strict
error: attribute 'cycle' missing, at /nix/var/nix/profiles/per-user/root/channels/nixpkgs/nixos/modules/tasks/filesystems.nix:214:119
(use '--show-trace' to show detailed location information)
````
We can't serialize derivations, so need `literalExample` hack. So adding a function type wouldn't make things worse.

As for selector function, I'd like to have 2 variants: `types.listSelector` and `types.attrsSelector`. Both represent a function, that takes an attrset input parameter, but produce list and attrs respectively. *Mabe* we can make it parametrized type (`types.listSelector pkgs`), but I'm not sure it is possible. The postgresql example would look then like:
```
options.pg = mkOption { default = pkgs.postgresql; };
options.plugins = mkOption {
  type = types.listSelector config.pg.pkgs;
  literalExample = ''pkgs: [ pkgs.pg_repack ]'';
  default = _: [];
};
config = {
  ... "${config.pg.withPackages config.plugins}/bin/postgres ....
};
```
Actually, I like nixsap style more:
```
options.plugins = mkOption {
  type = types.attrsSelector config.pg.pkgs;
  literalExample = ''pkgs: { inherit (pkgs) pg_repack; }'';
  default = _: {};
};
config = {
  ... "${config.pg.withAttrPackages config.plugins}/bin/postgres ....
};
```
PS: this was already started by @nbp [8 years ago](https://github.com/NixOS/nixpkgs/commit/6669cf61f44d750677462d46ee1ac987b7cae0d6)

https://github.com/NixOS/nixpkgs/blob/db7017362776cd04fc07ae89ec2d00f247df5ecd/nixos/modules/misc/nixpkgs.nix#L17-L43
