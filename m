From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/lib/make-disk-image: performance regression since 16.03
Date: Wed, 16 Nov 2016 15:46:39 +0000
Message-ID: <20471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20471
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

24f8cf08 changes `nixos/lib/make-disk-image` to use nixos-install, but that doesn't copy the closure correctly so it takes way longer to build.

To reproduce run:
```
         nix-build \
             '<nixpkgs/nixos>' \
             -A config.system.build.amazonImage \
             --arg configuration "{ imports = [ <nixpkgs/nixos/maintainers/scripts/ec2/amazon-image.nix> ]; ec2.hvm = true; }"
```
And to make things worse, `nixos-install` uses `-j 1` by default. This is considered a regression, ami image takes now ~35min to build.

cc @obadz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20471
