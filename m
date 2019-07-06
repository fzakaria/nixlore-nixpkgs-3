From: "dnaq" <dnaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustCrate: erroneously builds binary as library
Date: Sat, 06 Jul 2019 07:17:28 +0000
Message-ID: <64313.c508903846@nixpkgs.nixlore.dev>
In-Reply-To: <64313@nixpkgs.nixlore.dev>
References: <64313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64313#issuecomment-508903846
X-GitHub-Login: dnaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
➜  pkgs git:(build-rust-crate) ✗ rg c_vec
applications/window-managers/way-cooler/way-cooler.nix
19:  deps.c_vec."1.2.1" = {};
21:    c_vec = "1.2.1";

applications/window-managers/way-cooler/crates-io.nix
110:# c_vec-1.2.1
112:  crates.c_vec."1.2.1" = deps: { features?(features_.c_vec."1.2.1" deps {}) }: buildRustCrate {
113:    crateName = "c_vec";
118:  features_.c_vec."1.2.1" = deps: f: updateFeatures f (rec {
119:    c_vec."1.2.1".default = (f.c_vec."1.2.1".default or true);
134:      (crates."c_vec"."${deps."cairo_rs"."0.2.0"."c_vec"}" deps)
149:    c_vec."${deps.cairo_rs."0.2.0".c_vec}".default = true;
191:    (features_.c_vec."${deps."cairo_rs"."0.2.0"."c_vec"}" deps)
```
