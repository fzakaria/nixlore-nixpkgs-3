From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iosevka, iosevka-bin: 2.3.3 -> 3.2.2
Date: Sun, 24 May 2020 11:28:19 +0000
Message-ID: <88533.r417349488@nixpkgs.nixlore.dev>
In-Reply-To: <88533@nixpkgs.nixlore.dev>
References: <88533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88533#pullrequestreview-417349488
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think [this](https://github.com/NixOS/nixpkgs/blob/37cdb3c5c96ed5b9b0c539e064466d379456889f/pkgs/development/node-packages/node-packages-v10.json#L92) should be moved to `node-packages-v12.json`, since Iosevka now [requires](https://github.com/be5invis/Iosevka/blob/09e506362da05b70c76c01da090542d15e210b77/package.json#L6) Node > 12.

For the same reason, we might need

```nix
  iosevka = callPackage ../data/fonts/iosevka {
    nodejs = nodejs-12_x;
    nodePackages = nodePackages_12_x;
  };
```

in `all-packages.nix`.
