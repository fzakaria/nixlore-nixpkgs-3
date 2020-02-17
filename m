From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: 3.0.2 -> 3.1.0
Date: Mon, 17 Feb 2020 18:16:57 +0000
Message-ID: <79941.c587109774@nixpkgs.nixlore.dev>
In-Reply-To: <79941@nixpkgs.nixlore.dev>
References: <79941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79941#issuecomment-587109774
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe we're just waiting on @ocharles to re-review, since he's the maintainer.

If you can't wait for that, an overlay works just fine (and is what I'm using):

```nix
# ~/.config/nixpkgs/overlays/fish.nix
self: super:

{
  fish = super.fish.overrideAttrs (old: rec {
    version = "3.1.0";

    patches = [ ];

    src = super.fetchurl {
      url =
        "https://github.com/fish-shell/fish-shell/releases/download/${version}/${old.pname}-${version}.tar.gz";
      sha256 = "0s2356mlx7fp9kgqgw91lm5ds2i9iq9hq071fbqmcp3875l1xnz5";
    };

    postInstall = "";
  });
}
```
