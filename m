From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] tree-wide: Fix with nixUnstable
Date: Sat, 22 Feb 2020 08:01:25 +0000
Message-ID: <80775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80775
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
`nix` command is gated on unstable Nix, breaking our usage of that.

Supersedes: #80724

###### Things done
I ran `nixos-rebuild switch` with the following in my config:

```nix
{
  nixpkgs.overlays = [
    (self: super: {
      nix = super.nixUnstable;
    })
  ];

  nix.package = pkgs.nixUnstable;
}
```

- [x] Verified that nixos-option builds
- [x] Verified that system is activated correctly
- [⏳] Ran `nixosTests.installer`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/80775
base-commit: e4af779056318fa830de52080dca08464d0d2bf9
