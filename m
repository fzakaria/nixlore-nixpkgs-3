From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell: Setup.hs isn't only compiled with setup-depends
Date: Mon, 10 Apr 2017 23:23:44 +0000
Message-ID: <24809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24809
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a project with a .cabal file containing:
```
custom-setup
  setup-depends: Cabal >= 1.22,
                 base,
                 process   >= 1.1.0.1  && < 1.6,
                 filepath   >= 1.3      && < 1.5
```
From the Cabal docs, it seems like the Setup.hs file should only be compiled with those dependencies - i.e. it shouldn't include dependencies from libraries.

Instead what I'm seeing is that all dependencies are available when Setup.hs is compiled. This is causing problems when I have 2 libraries with the same modules.

I've currently worked around this problem by overriding `preCompileBuildDriver`:
```nix
haskell.lib.overrideCabal (self.callPackage ./utils/nix/etlas.nix { }) (drv: {
  preCompileBuildDriver = ''
    # Work around both Cabal and etlas-cabal having the same modules
    setupCompileFlags+=" -hide-package=etlas-cabal"
  '';
  isLibrary = false;
  jailbreak = true;
})
```
I don't think this is critical to fix - I don't think we'll see this many more times than once. I'm mostly filing a ticket to reference.

@peti

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24809
