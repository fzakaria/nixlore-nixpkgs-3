From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: utop does not work with OCaml 4.04 (ocamlPackages_latest)
Date: Thu, 04 May 2017 13:37:36 +0000
Message-ID: <25499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25499
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
$ nix-shell -I nixpkgs=. -p ocamlPackages_latest.utop --run utop
/nix/store/v1z8h3b9wa9z411bza3i6mlgvnj4kdsr-utop-1.19.3/bin/utop not found or is not a bytecode executable file
```

This is exactly the same error I reported for camlp5 here #25367 and fixed in #25442 by adding:

```
  dontStrip = true;
```

to the derivation.

I thought the same fix would fix the problem for utop as well since:

```
$ ls -l /nix/store/v1z8h3b9wa9z411bza3i6mlgvnj4kdsr-utop-1.19.3/bin/utop
-r-xr-xr-x 1 root root 975  1 janv.  1970 /nix/store/v1z8h3b9wa9z411bza3i6mlgvnj4kdsr-utop-1.19.3/bin/utop
```

we clearly see that the file has been improperly shrinked, but when I tested this it seemed that it wouldn't change anything (as if the attribute was not taken into account).

## Technical details

```
$ nixos-version 
17.03.1098.a162c6c828 (Gorilla)
```

cc the maintainer of utop @FlorentBecker (BTW you appear as @gal_bolle in the maintainer list, and this clearly isn't you GitHub handle anymore)
cc @vbgl @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25499
