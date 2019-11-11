From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envoy: 1.3.0 -> 1.11.1
Date: Mon, 11 Nov 2019 23:47:21 +0000
Message-ID: <69279.rc344960363@nixpkgs.nixlore.dev>
In-Reply-To: <69279.patch.a2ea9714f19d@nixpkgs.nixlore.dev>
References: <69279@nixpkgs.nixlore.dev> <69279.patch.a2ea9714f19d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69279#discussion_r344960363
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/envoy/default.nix b/pkgs/tools/networking/envoy/default.nix
> @@ -0,0 +1,116 @@
> [...]
> +      sed -e '/^FILE:@bazel_gazelle_go_repository_tools.*/d' -i $bazelOut/external/\@*.marker
> +
> +      # Remove the autoconf caches
> +      rm -rf $bazelOut/external/com_github_gperftools_gperftools/autom4te.cache
> +      sed -e '/^FILE:@com_github_gperftools_gperftools/autom4te.cache.*/d' -i $bazelOut/external/\@*.marker
> +    '';
> +
> +    sha256 = "1sq8qdbg8f94dbyc607xpq2yrhw61j3yxq6kggywp6fbbg89fh55";

I'm trying to build this locally to verify that it works, and I'm getting a hash mismatch:

```
$ nix-build -f . -A envoy
...
INFO: All external dependencies fetched successfully.
Loading: 379 packages loaded
Loading: 379 packages loaded
Loading: 379 packages loaded
@nix { "action": "setPhase", "phase": "installPhase" }
installing
hash mismatch in fixed-output derivation '/nix/store/zr2djgq4yra1gyjvgdrmz4qjmfkl3x2m-envoy-1.11.1-deps':
  wanted: sha256:1sq8qdbg8f94dbyc607xpq2yrhw61j3yxq6kggywp6fbbg89fh55
  got:    sha256:0xlgw90m8sk47c6mr561hh7gbczsxlc8cqc2yr8xkv6vgdzydmz5
```
This was after rebasing onto upstream master, before which I saw a _different_ hash for  `got:`. Is it possible that not enough is being cleaned up here or somehow the rule isn't running?
