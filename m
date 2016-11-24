From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rustUnstable builds rustc twice
Date: Thu, 24 Nov 2016 15:45:59 +0000
Message-ID: <20692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20692
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

with nixpkgs in revision `d074a5a07ee5fa96d5f4994b489c50dea1e4745a` i want to build rustUnstable and see this:

```
time nix-env -I nixpkgs=/root/nixpkgs -f /root/nixpkgs/default.nix -iA rustUnstable --cores 8 -j1
installing ‘cargo-master-2016-07-25’
installing ‘rustc-master-1.13.0-g308824a’
these derivations will be built:
  /nix/store/4r3isl9m0x72l9psz2vw6nw8a6fgj3d8-rustc-beta-2016-08-17-ge627a2e.drv
  /nix/store/qq2ykk0nafgq9in0vxr7jjgfdxc3y0q2-cargo-0.14.0.drv
  /nix/store/jq840z5ii6mywn01scwykya7bga93kp8-cargo-beta-2016-07-25-fetch.drv
  /nix/store/2qlnahc6cvhxamsddilmm64qzh1aahl0-cargo-beta-2016-07-25.drv
  /nix/store/w6r4mbxrgq3mzpdglk7ybpv4rzcgf56a-rustc-master-1.13.0-g308824a.drv
  /nix/store/6gdzbb3y6160yjizcc1nxwp4qg6mf2q0-cargo-master-2016-07-25.drv
```

so, does it really make sense to build `rustc-master` and `rustc-beta`?

@shlevy @the-kenny 

## Technical details

* System: (NixOS: `16.09 but with nixpkgs master`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20692
