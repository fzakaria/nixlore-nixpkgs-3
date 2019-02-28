From: "qolii" <qolii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remote builds confusion
Date: Thu, 28 Feb 2019 00:53:57 +0000
Message-ID: <56499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56499
X-GitHub-Login: qolii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I am trying to get NixOS remote building to work (i.e. builds for one x86_64 machine's `nixos-rebuild` performed on another). Following [the guide](https://nixos.wiki/wiki/Distributed_build), I added the following to my `nix` set in `configuration.nix`:
```
  buildMachines = [
    {
      hostName = "builder"; # Set up in /root/.ssh/config
      system = "x86_64-linux";
      maxJobs = 4;
      speedFactor = 8;
      supportedFeatures = [ "big-parallel" ];
      mandatoryFeatures = [ ];
    }
  ];
  distributedBuilds = true;
  extraOptions = ''
    builders-use-substitutes = true
  ';
```
and have set up ssh access to my remote builder (and verified I can run `ssh builder` successfully as root).

Also, `# nix ping-store --store ssh://builder` produces zero output (which I interpret to mean success).

However:
```
# nixos-rebuild switch -j0
these derivations will be built:
  /nix/store/k01kiwcnjm6j6a6sq3cbfmlvd8qjiy0f-aws-c-common-0.3.2.drv
  /nix/store/ragfzf89ivsd83snh7bq1p773wz52vww-aws-c-event-stream-0.1.1.drv
  /nix/store/i6ycbw84j6jc7z8knz3h7r156rmraiy9-aws-sdk-cpp-1.7.53.drv
  /nix/store/nz7idb483pz5nrzxg244p2vbanp3qwab-brotli-1.0.7.drv
  /nix/store/cbvbgjnbcn81sy0gw04cfsfjqhxxb0bj-nix-2.2.drv
  /nix/store/k1d2y1yg4hsip2zd75588dkj2h7cbah0-nixos-rebuild.drv
building '/nix/store/nz7idb483pz5nrzxg244p2vbanp3qwab-brotli-1.0.7.drv' on 'ssh://builder'...
waiting for locks or build slots...
copying 9 paths...
copying path '/nix/store/ia5hdwq1cjpsyrjg5izixx7wff7i545z-libssh2-1.8.0' to 'ssh://builder'...
copying path '/nix/store/i6ji463qz3mb4d7xnm99yr1i0hg55l3i-libkrb5-1.15.2' to 'ssh://builder'...
copying path '/nix/store/nnqkvpfqxkc5qsi8aylzz0z8g499rskx-libxml2-2.9.9' to 'ssh://builder'...
error: cannot add path '/nix/store/ia5hdwq1cjpsyrjg5izixx7wff7i545z-libssh2-1.8.0' because it lacks a valid signature
error (ignored): unexpected end-of-file
error: cannot add path '/nix/store/nnqkvpfqxkc5qsi8aylzz0z8g499rskx-libxml2-2.9.9' because it lacks a valid signature
error (ignored): writing to file: Broken pipe
error: unexpected end-of-file
builder for '/nix/store/nz7idb483pz5nrzxg244p2vbanp3qwab-brotli-1.0.7.drv' failed with exit code 1
cannot build derivation '/nix/store/cbvbgjnbcn81sy0gw04cfsfjqhxxb0bj-nix-2.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/k1d2y1yg4hsip2zd75588dkj2h7cbah0-nixos-rebuild.drv': 1 dependencies couldn't be built
```

What am I dong wrong here?



## Technical details
```
 # nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.16, NixOS, 19.03.git.f83b393 (Koi)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-18.09pre133640.ea145b68a01, nixpkgs-18.09pre133932.ee28e35ba37"`
 - nixpkgs: `/nix/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56499
