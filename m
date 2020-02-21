From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] tree-wide: Fix with nixUnstable
Date: Fri, 21 Feb 2020 12:58:58 +0000
Message-ID: <80724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80724
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
It is great that the experimental commands are now gated but since we are dogfooding them, we need to open the gates.

I ran `nixos-rebuild switch` with the following in my config:

###### Things done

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
- Did not check nixos-install

---
GitHub: https://github.com/NixOS/nixpkgs/pull/80724
base-commit: 448c671a6286f02e4aa5f10448ff841bc4ef9f7e
