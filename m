From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "Setup: configure script not found." Error when building haskell package from ghc822
Date: Mon, 25 Jun 2018 10:29:34 +0000
Message-ID: <42559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42559
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I tried to implement `servant` and `servant-auth` for my pet project. So I want to use the new version of both packages.

When I am building it, I keep adding the dependencies it needed and so far it works fine (still manageable). Howere, whin it comes to `network` packages, I got 


### Steps to reproduce

Due to to many codes involved, I posted in [this gist](https://gist.github.com/Rizary/9fdb9e91b4f111a2d7b098a102eb3df8) (note: if you want for me to put here please let me know.)

Just use the above gist. For nixpkgs this is how to obtain it:
1. Use this code in here https://nixos.wiki/wiki/How_to_fetch_Nixpkgs_with_an_empty_NIX_PATH
2. Obtain the `nixpkgs` packages from `nixpkgs-channel` repo and pointing it to version `18.03`

For each downloaded packages, it is basically pointing to `head` on each repo and using `callCabal2nix`. For an example is:

**network.nix**
```
let
  fetchPkgs   = import ./nixpkgs.nix;
  initialPkgs = import fetchPkgs {};

  sources = rec {
    network-pinned-github = initialPkgs.pkgs.lib.importJSON ./network.json;
    network = initialPkgs.pkgs.fetchFromGitHub {
      owner = "haskell";
      repo  = "network";
      inherit (network-pinned-github) rev sha256;
    };
  };
in
  sources.network
```

**network.json**

```
{
  "url": "https://github.com/haskell/network",
  "rev": "fe2d96ac140e0af6c6156b49c1905d6a499fbbc2",
  "date": "2018-05-29T14:03:25+09:00",
  "sha256": "0lpcw93ncsgb6n8i0c9w44kndvqz23yjfln3xrlps0yrcbnmnx0k",
  "fetchSubmodules": true
}
```
## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.49, NixOS, 18.03.132684.f3c913d466f (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.03.132684.f3c913d466f"`
 - channels(rizilab): `"nixosUnstable-18.09pre142796.4b649a99d84, nixosUnstableSmall-18.09pre142840.e701948f5a3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42559
