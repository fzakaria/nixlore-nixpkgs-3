From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipget: init at 0.2.5
Date: Mon, 23 Oct 2017 03:34:35 +0000
Message-ID: <30704.rc146160817@nixpkgs.nixlore.dev>
In-Reply-To: <30704.rc146156597@nixpkgs.nixlore.dev>
References: <30704@nixpkgs.nixlore.dev> <30704.rc146156597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30704#discussion_r146160817
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ipget/default.nix b/pkgs/applications/networking/ipget/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  extraSrcPaths = [
> +    (fetchgx {
> +      inherit name src;
> +      sha256 = "1d4w8zl5mcppn3d4bl7qdkiqlf8gi3z2a62nygx17bqpa3da8cf3";
> +    })
> +  ];
> + 
> +  goDeps = ../../../tools/package-management/gx/deps.nix;

I tried and I couldn't do even the step 1 of your instruction really:
```
% export GOPATH=`pwd`
% go get -d github.com/ipfs/ipget
package gx/ipfs/QmQa2wf1sLFKkjHCVEbna8y5qhdMjL8vtTJSAc48vZGTer/go-ipfs/path: unrecognized import path "gx/ipfs/QmQa2wf1sLFKkjHCVEbna8y5qhdMjL8vtTJSAc48vZGTer/go-ipfs/path" (import path does not begin with hostname)
package gx/ipfs/QmVcLF2CgjQb5BWmYFWsDfxDjbzBfcChfdHRedxeL3dV4K/cli: unrecognized import path "gx/ipfs/QmVcLF2CgjQb5BWmYFWsDfxDjbzBfcChfdHRedxeL3dV4K/cli" (import path does not begin with hostname)
package gx/ipfs/Qmdk8Ea9GkbwHr7UNKVYaLRwwHSt69xBXuSvRVyNWZ9sZE/fallback-ipfs-shell: unrecognized import path "gx/ipfs/Qmdk8Ea9GkbwHr7UNKVYaLRwwHSt69xBXuSvRVyNWZ9sZE/fallback-ipfs-shell" (import path does not begin with hostname)
```
You see, ipfs projects use their own dependency management stack called ```gx```, which, according to them, is a different thing from what is usually used in go. However it seems like not everything that is needed for build gets downloaded by ```gx```, this is why this needed goDeps attribute as well.
