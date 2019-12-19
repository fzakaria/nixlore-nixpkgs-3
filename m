From: "davidtwco" <davidtwco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Merge pull request #75946 from davidtwco/computecpp-init
Date: Thu, 19 Dec 2019 14:48:51 +0000
Message-ID: <75946.rc359897688@nixpkgs.nixlore.dev>
In-Reply-To: <75946.patch.853372bfaf55@nixpkgs.nixlore.dev>
References: <75946@nixpkgs.nixlore.dev> <75946.patch.853372bfaf55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75946#discussion_r359897688
X-GitHub-Login: davidtwco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/computecpp/default.nix b/pkgs/development/compilers/computecpp/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +      "ldd-link"
> +      "llvm-spirv"
> +      "module-pack-wrapper"
> +      "sycl-bundler"
> +    ];
> +    libaries = stdenv.lib.makeLibraryPath [
> +      stdenv.cc.cc.lib
> +      ncurses5

I'd appreciate advice from reviewers on how best to fix a issue with this package. When running the binary, I get the following output:

```
/nix/store/anf6w9ad9577d121w8v2jxhp9m09ycil-computecpp-1.2.0/bin/compute: /nix/store/7fnhs9lg64fgzx13d2skjrckiic2yqsk-ncurses-6.1-20190112-abi5-compat/lib/libtinfo.so.5: no version information available (required by /nix/store/anf6w9ad9577d121w8v2jxhp9m09ycil-computecpp-1.2.0/bin/compute)
```

I believe this is due to the original binary being compiled with an older version of `libtinfo.so.5`, but I'm not sure what I can do about that.
