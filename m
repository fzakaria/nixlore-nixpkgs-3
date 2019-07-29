From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add intel-compute-runtime / Intel NEO driver stack
Date: Mon, 29 Jul 2019 09:32:40 +0000
Message-ID: <63705.rc308136618@nixpkgs.nixlore.dev>
In-Reply-To: <63705.rc308071596@nixpkgs.nixlore.dev>
References: <63705@nixpkgs.nixlore.dev> <63705.rc308071596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63705#discussion_r308136618
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencl-clang/default.nix b/pkgs/development/libraries/opencl-clang/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +    clang-unwrapped = addPatches "clang" llvmPkgs.clang-unwrapped;
> +
> +    clang = llvmPkgs.clang.override {
> +      cc = clang-unwrapped;
> +      cc-wrapper = runCommand "cc-wrapper" {
> +        nativeBuildInputs = [ patch ];
> +      } ''
> +        patch -p1 -i ${./cc-wrapper.patch} -o $out ${../../../build-support/cc-wrapper/cc-wrapper.sh}

ok, before we merge this, it should be applied and the branch changed to staging.
