From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Darwin caffe
Date: Tue, 07 Aug 2018 15:05:04 +0000
Message-ID: <44616.rc208268261@nixpkgs.nixlore.dev>
In-Reply-To: <44616.rc208262712@nixpkgs.nixlore.dev>
References: <44616@nixpkgs.nixlore.dev> <44616.rc208262712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44616#discussion_r208268261
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/caffe/default.nix b/pkgs/applications/science/math/caffe/default.nix
> @@ -1,27 +1,50 @@
> [...]
> +  };
> +
> +  # work around /usr/lib having different lib names than the framework
> +  macblas = runCommand "macblas" {
> +    propagatedBuildInputs = [ Accelerate ];
> +  } ''
> +    mkdir -p $out/lib
> +    ln -s /System/Library/Frameworks/Accelerate.framework/Versions/A/Frameworks/vecLib.framework/Versions/A/libBLAS.dylib $out/lib/libblas.dylib

Yes that's right there are no libraries in that derivation. But this will break when we reintroduce sandboxing.

Have you tried to just use Openblas here? It should work on darwin.
