From: "jml" <jml@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No way to have Haskell executable (or test) depend on binary at runtime
Date: Sun, 24 Jul 2016 10:33:07 +0000
Message-ID: <17226.c234769774@nixpkgs.nixlore.dev>
In-Reply-To: <17226@nixpkgs.nixlore.dev>
References: <17226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17226#issuecomment-234769774
X-GitHub-Login: jml
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to have a [generic wrapper for doing this for Haskell packages](https://github.com/jml/nix-haskell-example/blob/master/extended.nix). Repasting here.

``` nix
{
  addRuntimeDependency = drv: x: addRuntimeDependencies drv [x];
  addRuntimeDependencies = drv: xs: haskell.lib.overrideCabal drv (drv: {
    buildDepends = (drv.buildDepends or []) ++ [ pkgs.makeWrapper ];
    postInstall = ''
      ${drv.postInstall or ""}
      for exe in "$out/bin/"* ; do
        wrapProgram "$exe" --prefix PATH ":" \
          ${pkgs.lib.makeBinPath xs}
      done
    '';
  });
}
```

I don't have bandwidth to handle the PR for this, but others are welcome.
