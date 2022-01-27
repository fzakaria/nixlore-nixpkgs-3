From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable debug symbols for all packages
Date: Thu, 27 Jan 2022 23:36:11 +0000
Message-ID: <18530.c1023740220@nixpkgs.nixlore.dev>
In-Reply-To: <18530@nixpkgs.nixlore.dev>
References: <18530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18530#issuecomment-1023740220
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Maybe Nix even already does this.

Unfortunately, it doesn't:

Script I used to test this
```bash
#!/usr/bin/env bash
set -exuo pipefail

export NIX_PATH=nixpkgs=/home/linus/nixpkgs/master
root=/scratch/missing-output-test
cachestore=$root/cache
deststore=$root/testing

for store in $deststore; do
    if [[ -d "$store" ]]; then
        chmod -R u+w $store
        rm -r $store
    fi
    mkdir -p $store
done

opts=(--secret-key-files '' --builders '')

cd $root
cat >expr.nix <<\EOF
let pkgs = import <nixpkgs> {}; in
rec {
  hello = pkgs.hello.overrideAttrs (o: {
    preConfigure = "exec 5>&2 2>/dev/null >/dev/null";
    separateDebugInfo = true;
    postFixup = "date | tee $out/date $debug/date";
  });
  refhello = pkgs.runCommand "refhello" {} ''
    date > $out
    echo ${hello} >> $out
  '';
}
EOF
drv=$(nix-instantiate "${opts[@]}" --store $cachestore expr.nix -A refhello)
out=$(nix-instantiate "${opts[@]}" --store $cachestore --eval expr.nix -A hello.out.outPath --json | jq -r)
debug=$(nix-instantiate "${opts[@]}" --store $cachestore --eval expr.nix -A hello.debug.outPath --json | jq -r)
ref=$(nix-instantiate "${opts[@]}" --store $cachestore --eval expr.nix -A refhello.outPath --json | jq -r)

nix-store "${opts[@]}" --store $cachestore -r $drv
nix-store "${opts[@]}" --store $cachestore --delete $debug

nix-build "${opts[@]}" --store $deststore --extra-substituters $cachestore --no-require-sigs expr.nix -A refhello
nix-build "${opts[@]}" --store $deststore --extra-substituters $cachestore --no-require-sigs expr.nix -A hello.debug

grep . {$cachestore,$deststore}/{{$out,$debug}/date,$ref}

```
I suspect it shouldn't be too hard to change that though.
