From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: odfpy build broken
Date: Sat, 03 Feb 2018 13:49:38 +0000
Message-ID: <33362.c362808216@nixpkgs.nixlore.dev>
In-Reply-To: <33362@nixpkgs.nixlore.dev>
References: <33362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33362#issuecomment-362808216
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rleppink 
Nixpkgs at c1d9aff56e0 should produce 
```
nix-build -A python2.pkgs.odfpy
/nix/store/pbdag7v39nh7q10pjwdvx1f840ymqbb9-python2.7-odfpy-1.3.6

nix-build -A python3.pkgs.odfpy
/nix/store/gnrgghiww13sk72k2c2nymxynx5xqxx2-python3.6-odfpy-1.3.6
```

Nixpkgs at 42b9b8f7c86 should produce
```
nix-build -A python2.pkgs.odfpy
/nix/store/aar63w0dz4dls343jzpkg30wwfnwbsf8-python2.7-odfpy-1.3.6

nix-build -A python3.pkgs.odfpy
/nix/store/l503fkfxa2lggcfjgs5jq9ki0h9x4d0m-python3.6-odfpy-1.3.6
```

In your log it produces
```
/nix/store/pbdag7v39nh7q10pjwdvx1f840ymqbb9-python2.7-odfpy-1.3.6
```



which implies you are actually using a different `nixpkgs` (did you set `-I` or `NIX_PATH`) or overrides (overlays?).
