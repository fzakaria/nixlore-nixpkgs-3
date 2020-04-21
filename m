From: "notpeelz" <notpeelz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] improve obs-v4l2sink
Date: Tue, 21 Apr 2020 17:22:26 +0000
Message-ID: <85690.c617300084@nixpkgs.nixlore.dev>
In-Reply-To: <85690@nixpkgs.nixlore.dev>
References: <85690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85690#issuecomment-617300084
X-GitHub-Login: notpeelz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 32-bit derivation can be tested with this:
```nix
{ pkgs ? import ./nixpkgs {}, is32bit ? false }:

with pkgs.lib;
let
  deps = pkgs: {
    inherit (pkgs)
      obs-studio
      obs-v4l2sink;
  };
  depsAttrset = if is32bit
    then deps pkgs.pkgsi686Linux.pkgs
    else deps pkgs;
in pkgs.stdenv.mkDerivation {
  name = "env";
  buildInputs = attrValues depsAttrset;
  shellHook = ''
    echo "obs-studio: ${depsAttrset.obs-studio.outPath}"
    echo "obs-v4l2sink: ${depsAttrset.obs-v4l2sink.outPath}"
    ln -sfT \
      ${depsAttrset.obs-v4l2sink}/share/obs/obs-plugins/v4l2sink \
      ~/.config/obs-studio/plugins/v4l2sink
  '';
  unpackPhase = ":";
  installPhase = "touch $out";
}
```

```
$ nix-shell --arg is32bit true
```
