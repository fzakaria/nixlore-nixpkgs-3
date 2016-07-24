From: "jml" <jml@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No way to have Haskell executable (or test) depend on binary at runtime
Date: Sun, 24 Jul 2016 10:45:29 +0000
Message-ID: <17226.c234770307@nixpkgs.nixlore.dev>
In-Reply-To: <17226@nixpkgs.nixlore.dev>
References: <17226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17226#issuecomment-234770307
X-GitHub-Login: jml
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In a similar spirit:

``` nix
{
  addTestDependency = drv: x: addTestDependencies drv [x];
  addTestDependencies = drv: xs: haskell.lib.overrideCabal drv (drv: {
    preCheck = ''
      export PATH=${lib.makeBinPath xs}:$PATH

      ${drv.preCheck or ""}
    '';
  });
}
```
