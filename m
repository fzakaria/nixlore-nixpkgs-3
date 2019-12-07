From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hackage-packages.nix: systemd and spacecookie use wrong versions of dependencies
Date: Sat, 07 Dec 2019 01:22:37 +0000
Message-ID: <75119.c562799439@nixpkgs.nixlore.dev>
In-Reply-To: <75119@nixpkgs.nixlore.dev>
References: <75119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75119#issuecomment-562799439
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann The haskell stuff in nixpkgs follows the most recent Stackage LTS versions by default:

https://github.com/NixOS/nixpkgs/blob/c7db5662788a1f6f294c6a07980853ffb66a0154/pkgs/development/haskell-modules/configuration-hackage2nix.yaml#L45-L46

It looks like `systemd` is in the above LTS, which locks its version at `1.2.0`:

https://github.com/NixOS/nixpkgs/blob/c7db5662788a1f6f294c6a07980853ffb66a0154/pkgs/development/haskell-modules/configuration-hackage2nix.yaml#L2052

You can build this `systemd` derivation like the following:

```console
$ cd nixpkgs/
$ nix-build -A haskellPackages.systemd
```

However, `hacakge2nix` also generates a derivation for the latest release of `systemd` on Hackage:

```console
$ nix-build -A haskellPackages.systemd_2_2_0
```

You'll need to create an override for `spacecookie` that uses the latest version of `systemd`.  Here's an example:

https://github.com/NixOS/nixpkgs/blob/c7db5662788a1f6f294c6a07980853ffb66a0154/pkgs/development/haskell-modules/configuration-common.nix#L1123-L1126

However, like you say, it looks like `systemd_2_2_0` requires a later version of `network`, so you'll have to create that override as well.

----------------------------------------------------------

Please send a PR adding the required overrides to `configuration-common.nix`, and marking `spacecookie` as not broken (by following this video: https://discourse.nixos.org/t/video-tutorial-how-to-fix-broken-haskell-packages-in-nix/3968).
