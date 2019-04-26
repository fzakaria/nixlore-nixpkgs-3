From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crawl: add .desktop file and use high-res app icon
Date: Fri, 26 Apr 2019 13:26:00 +0000
Message-ID: <59915.c487055822@nixpkgs.nixlore.dev>
In-Reply-To: <59915@nixpkgs.nixlore.dev>
References: <59915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59915#issuecomment-487055822
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For fixed-output derivations if the hash already matches a path in the store nix will skip the download and just use the existing path. Since you used `nix-prefetch-url` and used that hash I didn't get downloaded because the path already existed.

So changing the hash so that it no longer matches forces a rebuild, and then you get the mismatch because it wasn't correct.

I tend to do [Trust on first use](https://en.wikipedia.org/wiki/Trust_on_first_use) where you use a placeholder hash that for sure will be wrong
```
sha256 = "0000000000000000000000000000000000000000000000000000";
```

and then when the build fails with a hash mismatch you then substitute it with that hash
and assume it's correct.

I've done this locally and the hash used is correct
```
hash mismatch in fixed-output derivation '/nix/store/7spb1nsg7dj2bji2bgpai806vy4bmja4-2aa1166087e44e6585b26cedf1fe81b3f3ba547f.patch':
  wanted: sha256:0000000000000000000000000000000000000000000000000000
  got:    sha256:1jqrdv4wy18shg1fdabdb421232hg5micphkixcyzxd1lrmvadg0
```

##### more info at https://nixos.org/nixos/nix-pills/nix-store-paths.html
