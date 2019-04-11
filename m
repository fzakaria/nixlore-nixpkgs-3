From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [19.03] nix repl errors
Date: Thu, 11 Apr 2019 20:10:59 +0000
Message-ID: <59330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59330
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I just installed 19.03 on my brand new notebook, but when entering nix repl I get:
```
> :l <nixpkgs>
error: attempt to call something which is not a function but a path, at /nix/store/sdpyaycas6msg0nbpjzalw06j48i1nlw-nixos-19.03.172138.5c52b25283a/nixos/lib/fixed-points.nix:66:67
```
The same happens when I try to install something with `nix-env`:
```
$ nix-env -iA nixos.git-annex
error: attempt to call something which is not a function but a path, at /nix/store/sdpyaycas6msg0nbpjzalw06j48i1nlw-nixos-19.03.172138.5c52b25283a/nixos/lib/fixed-points.nix:66:67
```
Maybe related to #58585

### Steps to reproduce

Not sure.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

Cannot run this because:
```
$ nix-shell -p nix-info --run "nix-info -m"
error: attempt to call something which is not a function but a path, at /nix/store/sdpyaycas6msg0nbpjzalw06j48i1nlw-nixos-19.03.172138.5c52b25283a/nixos/lib/fixed-points.nix:66:67
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59330
