From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs: introduce `package-list.nix` and `trivialPackages` stage
Date: Thu, 24 Jan 2019 13:47:54 +0000
Message-ID: <50643.c457202241@nixpkgs.nixlore.dev>
In-Reply-To: <50643@nixpkgs.nixlore.dev>
References: <50643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50643#issuecomment-457202241
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made a test which showed:
- proposed approach runs a bit faster than original
- I don't observe "metrics improved"

Also, I've added a third option, indexed all-package.nix. It is like
```
self: super: {
  inherit (import ./all-packages.nix self super)
    package1
    package2
    package3
  ;
}
```
and measures how better would things be if "callPackage" string is offloaded until real need.

So, the result for 40000 packages:
- original runtime is 0.168197s, oxij's list is 0.144745s, index version is 0.08515s
- original has 96 bytes per package, oxij's list has 416, index has 96
- original has 1,7M on disk, oxij's has 927K, index has 498K

The test script:
```
#!/usr/bin/env bash

NUM_PACKAGES="${1:-100}"

mkdir -p packages

echo 'self: super: with self; {' > all-packages.nix
echo 'self: super: { inherit (import ./all-packages.nix self super)' > all-packages-index.nix
echo 'self: super:
let nameValuePair = n: v: { name = n; value = v; };
in builtins.listToAttrs
    (map (path: nameValuePair (baseNameOf (toString path)) path) [' > packages-list.nix
for p in $(seq 1 $NUM_PACKAGES); do
  echo "package$p = callPackage ./packages/$p;" >> all-packages.nix
  echo "package$p" >> all-packages-index.nix
  echo "./packages/package$p" >> packages-list.nix
done
echo '}' >> all-packages.nix
echo ';}' >> all-packages-index.nix
echo '])' >> packages-list.nix

# twice to reduce caching interfernece
for file in all-packages.nix all-packages.nix \
            all-packages-index.nix all-packages-index.nix \
            packages-list.nix packages-list.nix; do
  NIX_SHOW_STATS=1 NIX_COUNT_CALLS=1 \
    nix-instantiate --eval -E "builtins.attrNames (import ./$file {} {})" \
    2> result.$file 1>/dev/null
done
```
