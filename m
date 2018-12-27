From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass "exclude" args to mksquashfs for storage-deficient devices
Date: Thu, 27 Dec 2018 14:54:42 +0000
Message-ID: <42795.c450165040@nixpkgs.nixlore.dev>
In-Reply-To: <42795@nixpkgs.nixlore.dev>
References: <42795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42795#issuecomment-450165040
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm adding another hack to `make-squashfs.nix` in https://github.com/NixOS/nixpkgs/pull/52967/commits/e9775e5ca42ddd069fccfde6aadd3d0dc30f24bc. If it is merged, you can implement your niche request by overriding `comp` argument:
```
  squashfs = pkgs.callPackage <nixpkgs/nixos/lib/make-squashfs.nix> {
    storeContents = packagesToInstall ;
    comp = "xz -Xdict-size 100% -wildcards ${stdenv.lib.concatStringsSep " " (map (f: "-e '${f}' ") excludeWildcards)}";
  };
```
