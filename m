From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildGoModule modSha256 differs from unstable and 19.03
Date: Fri, 05 Jul 2019 13:02:09 +0000
Message-ID: <64346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64346
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It seems the `modSha256` differs between building on `unstable` and on `19.03`.

```shell
λ nix run -f channel:nixos-19.03 go -c go version 
[21 copied (591.7 MiB), 141.0 MiB DL]
go version go1.11.6 linux/amd64
λ nix run nixpkgs.go -c go version
[1 copied (373.7 MiB), 95.9 MiB DL]
go version go1.12.6 linux/amd64
```

There has been so issues with go modules hashes in go 1.12, so it might be the reason why it fails.

### Steps to reproduce

- Using this derivation https://github.com/vdemeester/nur-packages/blob/master/pkgs/athens/default.nix
- Building on unstable works : [see here](https://travis-ci.com/vdemeester/nur-packages/jobs/213524332)
- Building on 19.03 fails: [see here](https://travis-ci.com/vdemeester/nur-packages/jobs/213524330)

```
fixed-output derivation produced path '/nix/store/xa2110n19mzfyiwrvwi1j9p5rh39i51r-athens-0.5.0-go-modules' with sha256 hash '0l43q3x5a2vp0s9yng8hr4pb4fh922q8vd6xf1f6qys876x4b4q5' instead of the expected hash '1fanb3mhvnldkryz74yarcwl4ma6353mfkivs5hr678g6785srqj'
```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.1.15-300.fc30.x86_64, Fedora, 30 (Workstation Edition)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(vincent): `"home-manager, nixpkgs-19.09pre184383.e8d00113e23"`
 - nixpkgs: `/home/vincent/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64346
