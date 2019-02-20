From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moolticute: init at 0.30.8
Date: Wed, 20 Feb 2019 22:35:40 +0000
Message-ID: <54090.c465783185@nixpkgs.nixlore.dev>
In-Reply-To: <54090@nixpkgs.nixlore.dev>
References: <54090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54090#issuecomment-465783185
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirikaza I'll merge this when duplication is finally removed. The `src`, `meta` are duplicated for moolticute-udev packages, this smells bad.

If you don't want to go with multiple outputs (even if this perfectly fine in this case, as I'll explain later), you can also define the package as:
```
{ moolticute, runCommand }:
runCommand "moolticute-udev-${moolticute.version}" {
  inherit (moolticute) version;
} ''
    mkdir -p $out/lib/udev/rules.d
    sed -n '/^ \+cat > "$tmpfile" <<- EOF$/,/^EOF$/p' ${moolticute.src}/data/moolticute.sh | sed '1d;$d' > $out/lib/udev/rules.d/50-mooltipass.rules
''
```
`runCommand` is a very simplistic builder, that doesn't even have GCC.

As for dependencies and multiple outputs. Nix distinguishes (very rough) two sets of dependencies: build-time and run-time. Build-time are fetched and used when building derivation. Run-time are determined by Nix automagically (it greps every file in derivation for `/nix/store/xxxx...` strings). So even if building `moolticute.udev` requires qmake, etc, those won't be present in run-time dependencies. It will be cheap to install. Also, for Hydra (and by specifying `platforms = platforms.linux;` you've asked Hydra to build your package) it is better to build multi-output package, than multiple packages.
