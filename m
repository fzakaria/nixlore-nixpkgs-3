From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] Add (optional) license white/blacklisting
Date: Fri, 23 Jan 2015 15:34:22 +0000
Message-ID: <5892.c71210392@nixpkgs.nixlore.dev>
In-Reply-To: <5892@nixpkgs.nixlore.dev>
References: <5892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5892#issuecomment-71210392
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this call:

```
NIX_PATH=nixos-config=/home/m/config/nixos/nox.nix:nixpkgs=/home/m/nixpkgs nixos-rebuild dry-run -v 
```

And 

``` nix
nixpkgs.config = {
  allowUnfree = false;
  whitelistedLicenses = with lib.licenses; [ gpl3Plus ];
  blacklistedLicenses = with lib.licenses; [ gpl3Plus ];
};
```

In my config, the `mutualExclusive` check works (after my latest patch, though).

---

After some more debugging it turned out that a lot of packages have no license set, which makes the whole thing a bit useless,... anyways, it works for me now.

---

Some patches for code documentation will follow.
