From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Split pinentry flavors and enable udisks2 on install media again
Date: Wed, 16 Oct 2019 18:47:08 +0000
Message-ID: <71095.c542839664@nixpkgs.nixlore.dev>
In-Reply-To: <71095@nixpkgs.nixlore.dev>
References: <71095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71095#issuecomment-542839664
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To compare closure size increase, I built minimal installer isos (`nix-build nixos/release.nix -A iso_minimal.x86_64-linux`)


```
# Current master (without udisks, 334921ad31539786eb2aaaf71e258f51b9f4acbc):
492M	/nix/store/07pv3r2n73rj2nvksqwghh9rkqbw9my5-nixos-minimal-20.03pre130979.gfedcba-x86_64-linux.iso

# With udisks enabled as-is:
511M	/nix/store/xj1wdhhk9bv1rbh64jgw74l00fm4b4vb-nixos-minimal-20.03pre130979.gfedcba-x86_64-linux.iso

# This PR:
501M	/nix/store/1lbvisrk1nkfhmi24h2ks8ksbkbvbpqg-nixos-minimal-20.03pre130979.gfedcba-x86_64-linux.iso
```
