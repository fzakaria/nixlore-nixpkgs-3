From: "jglukasik" <jglukasik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.carto: init at 1.2.0
Date: Fri, 11 Oct 2019 02:18:39 +0000
Message-ID: <70226.c540871017@nixpkgs.nixlore.dev>
In-Reply-To: <70226@nixpkgs.nixlore.dev>
References: <70226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70226#issuecomment-540871017
X-GitHub-Login: jglukasik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whoops, spoke too soon :slightly_smiling_face:  Borg is failing with `attribute 'three' missing, at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/eval-1-lassulus.ewr1.nix.ci/pkgs/applications/science/math/sage/default.nix:65:13` 

My `nix-build -A sage` worked when i manually edited the `node-packages-v10.nix` file, but when i pinned on the json file and ran `generate`, it changes the attribute name from `three` to `three-0.108.0`... I'll take another look...

EDIT: I looked to see how other pinned nodePackages got around this, and it looks like they set an override in `default-v10.nix`, like `fast-cli = nodePackages."fast-cli-1.x".override { ... }`

I feel like i'm abusing this pattern somewhat, as i'm not really setting any overrides, but just using this to "rename" the package back to `nodePackages.three`. cc @svanderburg again to make sure this is appropriate.
