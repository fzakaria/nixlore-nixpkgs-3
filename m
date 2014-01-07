From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stdenv size regression
Date: Tue, 07 Jan 2014 18:47:23 +0000
Message-ID: <1469.c31766201@nixpkgs.nixlore.dev>
In-Reply-To: <1469@nixpkgs.nixlore.dev>
References: <1469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1469#issuecomment-31766201
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking in `PATH` is probably a bad idea both for security and purity (it is not clear to me that `PATH` is purer than `/bin/sh`, frankly). Best solution IMO (both to this and the `system(3)` impurity) is to have the first package built in the final stdenv be a two-stage `glibc+bash`:
- Step 1, a `glibc+bash` derivation that just builds glibc and puts a symlink to the bootstrap `sh` in `$out/bin` (and points `system(3)`/`popen(3)` to `$out/bin/sh`)
- Step 2, a `glibc+bash` derivation that copies stage 1 with hash rewriting to `$out`, builds `bash` based on `$out`, removes the `$out/bin/sh` symlink, and installs `bash` to `$out`

`glibc` and `bash` have circular dependencies on each other, and this is IMO the best way to resolve them. After this, every package can be built against this for both bash and glibc and thus shebangs should point appropriately.

Ideally, we'd have support for cycles in multiple outputs, then `glibc` and `bash` could be different outputs of the combined derivation, to provide logical separation (though of course due to the circular dependency neither could be realized without the other). @edolstra is this use case enough for you to consider accepting a patch to `nix` that would allow this?
