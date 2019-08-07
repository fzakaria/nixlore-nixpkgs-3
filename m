From: "rikhuijzer" <rikhuijzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_error:_file_=E2=80=98nixpkgs/nixos=E2=80=99_was_not_found_i?= =?utf-8?q?n_the_Nix_search_path_(add_it_using_$NIX=5FPATH_or_-I)?=
Date: Wed, 07 Aug 2019 06:50:09 +0000
Message-ID: <28763.c518964858@nixpkgs.nixlore.dev>
In-Reply-To: <28763@nixpkgs.nixlore.dev>
References: <28763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28763#issuecomment-518964858
X-GitHub-Login: rikhuijzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another way to trigger this is to expect `nix.nixPath` to add to the existing items by default. In my configuration I added 
```
nix.nixPath = [
  nixpkgs-overlays=/etc/nixos/overlays
];
```
which removed `nixpkgs` and `nixos-config` from `$NIX_PATH`. To be able to run `nixos-rebuild switch` again fix or remove the troublesome `nix.nixPath` listed above and run
```
nixos-rebuild switch -I nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs -I nixos-config=/etc/nixos/configuration.nix
```
This will fix the `$NIX_PATH`.
