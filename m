From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: init 5.0
Date: Tue, 19 Sep 2017 13:36:07 +0000
Message-ID: <29541.rc139693491@nixpkgs.nixlore.dev>
In-Reply-To: <29541.rc139627249@nixpkgs.nixlore.dev>
References: <29541@nixpkgs.nixlore.dev> <29541.rc139627249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29541#discussion_r139693491
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/5/llvm.nix b/pkgs/development/compilers/llvm/5/llvm.nix
> @@ -0,0 +1,150 @@
> [...]
> +    paxmark m unittests/ExecutionEngine/MCJIT/MCJITTests
> +    paxmark m unittests/ExecutionEngine/Orc/OrcJITTests
> +    paxmark m unittests/Support/SupportTests
> +    paxmark m bin/lli-child-target
> +  '';
> +
> +  preCheck = ''
> +    export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:$PWD/lib

I'm not sure, would that be preferable? (why?)

(this doesn't make it right, but FWIW this is what's done for LLVM 4 currently so probably applies there as well)
