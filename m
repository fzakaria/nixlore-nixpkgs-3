From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iso: error nixos-install with nur packages
Date: Fri, 28 Jun 2019 17:35:01 +0000
Message-ID: <53582.c506817200@nixpkgs.nixlore.dev>
In-Reply-To: <53582@nixpkgs.nixlore.dev>
References: <53582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53582#issuecomment-506817200
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked, does not work:
nixos-install --root /mnt
```
building the configuration in /mnt/etc/nixos/configuration.nix...
nix: src/libexpr/primops.cc:56: void nix::EvalState::realiseContext(const PathSet&): Assertion `store->isStorePath(ctx)' failed.
/run/current-system/sw/bin/nixos-install: line 99:  1303 Aborted                 nix build --out-link "$outLink" --store "$mountPoint" "${extraBuildFlags[@]}" --extra-substituters "$sub" -f '<nixpkgs/nixos>' system -I "nixos-config=$NIXOS_CONFIG"
```
nix --version
```
nix (Nix) 2.3pre6779_324a5dc9
```
nix-info -m
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.1.15, NixOS, 19.09pre184217.74e217e6af5 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3pre6779_324a5dc9`
 - channels(root): `"nixos-19.09pre184217.74e217e6af5"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
