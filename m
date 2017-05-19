From: "ob7" <ob7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Override package version help
Date: Fri, 19 May 2017 10:10:20 +0000
Message-ID: <25912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25912
X-GitHub-Login: ob7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using the standard nixos channel, but sometimes the packages within there are outdated.
I'm trying to install bitcoin 0.14.1, the version currently in stable is 0.12.0.
So I am trying to override the version like so:
```
(bitcoin.overrideDerivation (oldAttrs: {
      name = "bitcoin-0.14.1";
      core_version = "0.14.1";
      version = "0.14.1";
    }))
```
I'm using the same variable names that is within the bitcoin.nix file located at [pkgs/applications/altcoins/bitcoin.nix](https://github.com/NixOS/nixpkgs/blob/release-16.09/pkgs/applications/altcoins/bitcoin.nix)

But it appears to make no difference ( other than it doing a bare build of bitcoin which takes a while ).... but the version it installs is still 0.12.0.

What am I doing wrong here?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25912
