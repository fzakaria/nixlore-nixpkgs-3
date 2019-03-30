From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riot-desktop: use own yarn2nix
Date: Sat, 30 Mar 2019 23:15:59 +0000
Message-ID: <58597.c478297642@nixpkgs.nixlore.dev>
In-Reply-To: <58597@nixpkgs.nixlore.dev>
References: <58597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58597#issuecomment-478297642
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli wrote:
> I don't think vendoring moretea/yarn2nix this is the right approach.
> 
> Can't you just use https://github.com/Profpatsch/yarn2nix and the required dependencies in a nix expression?
> 
> I guess @Profpatsch will gladly help in case you encounter issues with using that :-)

Wouldn't it be the same?

From https://github.com/Profpatsch/yarn2nix#using-the-generated-nix-files-to-build-a-project:
```
  nixLib = pkgs.callPackage /path/to/yarn2nix/nix-lib {
    # WARNING (TODO): for now you need to use this checked out yarn2nix
    # because the upstream package (in haskellPackages) might have
    # broken dependencies (yarn-lock and yarn2nix are not in stackage)
```
