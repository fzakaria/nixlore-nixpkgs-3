From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tests fail due to failure to download curl source
Date: Fri, 15 Jul 2016 18:43:23 +0000
Message-ID: <16983.c233034602@nixpkgs.nixlore.dev>
In-Reply-To: <16983@nixpkgs.nixlore.dev>
References: <16983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16983#issuecomment-233034602
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couldn't make it work with
```
                pkgs.xorg.lndir
                pkgs.fontconfig
                pkgs.libxml2
                pkgs.libxslt
                pkgs.curl
```
@ericsagnes: reverting 1e53d4a for now in the hope that the tests will succeed and that we get a release.

We can merge it back in once changes are made such that `nix-build '<nixos/release.nix>' -A tests.installer.simple` succeeds.

cc @vcunat
