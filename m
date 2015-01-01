From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit: give output a nicer name
Date: Thu, 01 Jan 2015 20:16:29 +0000
Message-ID: <5521.c68496843@nixpkgs.nixlore.dev>
In-Reply-To: <5521@nixpkgs.nixlore.dev>
References: <5521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5521#issuecomment-68496843
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ git grep git-export
pkgs/applications/networking/instant-messengers/freetalk/default.nix:    name = "git-export-${s.name}";
pkgs/build-support/builder-defs/builder-defs.nix:                else if hasSuffixHack "-git-export" s then "git-dir"
pkgs/build-support/fetchgit/default.nix:, name ? "git-export"
pkgs/build-support/fetchgit/nix-prefetch-git:        finalPath=$(nix-store --print-fixed-path --recursive "$hashType" "$expHash" git-export)
pkgs/build-support/fetchgit/nix-prefetch-git:        tmpFile="$tmpPath/git-export"
pkgs/games/dwarf-fortress/default.nix:  sourceRoot = "git-export";
pkgs/games/dwarf-fortress/default.nix:    cp -f ./git-export/build/libgraphics.so $out/share/df_linux/libs/libgraphics.so
pkgs/tools/misc/ipxe/default.nix:  sourceRoot = "git-export/src";
pkgs/tools/misc/ldapvi/default.nix:    sourceRoot=git-export/ldapvi
pkgs/tools/misc/mdbtools/git.nix:    name = "mdbtools-git-export";
pkgs/tools/misc/pipelight/default.nix:  chmod u+w $wineDir/../git-export/debian/tools/
pkgs/tools/misc/pipelight/default.nix:        patchShebangs $wineDir/../git-export/debian/tools/
pkgs/tools/misc/pipelight/default.nix:        chmod -R +rwx ../git-export/
pkgs/tools/misc/pipelight/default.nix:        make -C ../git-export/patches DESTDIR=$wineDir install
pkgs/tools/system/proot/default.nix:  sourceRoot = "git-export/src";
```
