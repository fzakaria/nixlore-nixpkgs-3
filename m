From: "cocreature" <cocreature@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghcWithPackages fails for ghcjs-ng
Date: Tue, 19 Jun 2018 05:43:53 +0000
Message-ID: <42032.c398280941@nixpkgs.nixlore.dev>
In-Reply-To: <42032@nixpkgs.nixlore.dev>
References: <42032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42032#issuecomment-398280941
X-GitHub-Login: cocreature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that this fixes the error but `ghcWithPackages` still doesn’t behave correctly:

If I run ` nix-shell -p 'with import <nixpkgs> {}; haskell.packages.ghcjs84.ghcWithPackages (pkgs: [pkgs.dlist])' --command "ghcjs-pkg list"` I don’t see `dlist` and if I try to compile a file that imports `Data.DList` in that shell using `ghcjs` I get an error about missing modules.
