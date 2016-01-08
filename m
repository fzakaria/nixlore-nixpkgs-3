From: "Pitometsu" <Pitometsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkg: nixos-rebuild writing to file: No space left on device
Date: Fri, 08 Jan 2016 17:10:46 +0000
Message-ID: <12241.c170059683@nixpkgs.nixlore.dev>
In-Reply-To: <12241@nixpkgs.nixlore.dev>
References: <12241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12241#issuecomment-170059683
X-GitHub-Login: Pitometsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it eat so much space because of wrong configuration?

```
  nix = {
    extraOptions = ''
      auto-optimise-store = true
      env-keep-derivations = true
      gc-keep-outputs = true
      gc-keep-derivations = true
    '';
    maxJobs = pkgs.lib.mkForce 9;
    buildCores = pkgs.lib.mkForce 9;
    useChroot = true;
    binaryCaches = [ "https://cache.nixos.org/" # "https://hydra.nixos.org/" "https://hydra.cryp.to/"
    ];
  };

  nixpkgs.config = {
    allowUnfree = true;

    # With next options it have no space even to build packages:

    # CFLAGS="-march=core-avx2 -O2 -pipe"
    # stdenv.userHook = ''
    #   NIX_CFLAGS_COMPILE+=" -march=core-avx2 -O2 -pipe"
    # '';
}
```
