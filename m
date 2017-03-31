From: "josephjohncox" <josephjohncox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Postgresql shouldn't remove static libraries
Date: Fri, 31 Mar 2017 01:06:52 +0000
Message-ID: <24494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24494
X-GitHub-Login: josephjohncox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When trying to build a statically linked executable that depends on `libpq`, the linking will fail since the `postgresql`  derivation removes static libraries in the `postInstall` step.

## Technical details

The `postInstall` step for the postgresql derivation has had the following lines add in  5e074f10e1edd6684eb3d8c2cf924e2f265ff0cf

```
        # Remove static libraries in case dynamic are available.
        for i in $out/lib/*.a; do
          name="$(basename "$i")"
          if [ -e "$lib/lib/''${name%.a}.so" ] || [ -e "''${i%.a}.so" ]; then
            rm "$i"
          fi
        done
```

Note that this also leaves around the `.a` archives on Darwin, since the match is only for `.so`s

* System: (CentOS: 7.2)
* Nix version: (1.11.8)
* Nixpkgs version: (17.09pre104746.3d5e451)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24494
